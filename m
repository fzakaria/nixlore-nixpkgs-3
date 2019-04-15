From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Mon, 15 Apr 2019 14:47:56 +0000
Message-ID: <59217.c483283203@nixpkgs.nixlore.dev>
In-Reply-To: <59217@nixpkgs.nixlore.dev>
References: <59217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59217#issuecomment-483283203
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Before this PR

The following shell will lead to an inconsistent state of the Coq libraries:
(name this `shell-nofix.nix`)
```nix
let
  config.packageOverrides = pkgs:
    with pkgs; {
      coqPackages = let super = coqPackages; in super // rec {

        mathcomp = super.mathcomp.overrideDerivation (o: rec {
          version = "1.8.0";
          name = "coq${pkgs.coq.coq-version}-mathcomp-${version}";
          src = fetchFromGitHub {
            owner = "math-comp";
            repo = "math-comp";
            rev = "mathcomp-1.8.0";
            sha256 = "07l40is389ih8bi525gpqs3qp4yb2kl11r9c8ynk1ifpjzpnabwp";
          };
         });
        
        ## Uncomment to fix! 
        # mathcomp-bigenough = super.mathcomp-bigenough.overrideDerivation (oldAttrs: {
        #   propagatedBuildInputs = [mathcomp];
        # });
       };
    };
in
with import <nixpkgs> {inherit config;};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  
  buildInputs = [ coq ] ++ (with coqPackages; [ mathcomp mathcomp-bigenough ]);
}
```
Indeed, when we do
```bash
echo "From mathcomp Require Import all_ssreflect bigenough." > test.v
nix-shell shell-nofix.nix --run "coqtop -l test.v"
```
Coq fails with the following error message
```
Welcome to Coq 8.8.2 (April 2019)
File "[...]/test.v", line 1, characters 0-53:
Error:
Compiled library mathcomp.bigenough.bigenough (in file /nix/store/cdznaylb54c9ixhdgg30xqphlrc10pni-coq8.8-mathcomp-bigenough-1.0.0/lib/coq/8.8/user-contrib/mathcomp/bigenough/bigenough.vo) makes inconsistent assumptions over library mathcomp.ssreflect.eqtype
```
And I know no other way that propagating the dependencies by hand in the current state of the library.

# With this PR
We can now write `shell-fix.nix`:
```nix
let
  config.packageOverrides = pkgs:
    with pkgs; {
      coqPackages = pkgs.coqPackages.overrideScope' (self: super: {

        mathcomp = super.mathcomp.overrideDerivation (o: rec {
          version = "1.8.0";
          name = "coq${pkgs.coq.coq-version}-mathcomp-${version}";
          src = fetchFromGitHub {
            owner = "math-comp";
            repo = "math-comp";
            rev = "mathcomp-1.8.0";
            sha256 = "07l40is389ih8bi525gpqs3qp4yb2kl11r9c8ynk1ifpjzpnabwp";
          };
         });
       });
    };
in
with import <nixpkgs> {inherit config;};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  
  buildInputs = [ coq ] ++ (with coqPackages; [ mathcomp mathcomp-bigenough ]);
}
```
and then
```bash
nix-shell shell-fix.nix --run "coqtop -l test.v"
```
succeeds.
