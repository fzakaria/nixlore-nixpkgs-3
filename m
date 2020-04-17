From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Fri, 17 Apr 2020 00:03:57 +0000
Message-ID: <85100.c614960179@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-614960179
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any way to fix this without having to switch to nixos 20?

Yes, you can use @mpickering's NUR repository that contains all GHC versions.

Setup NUR as described on https://github.com/nix-community/NUR.

Then put the following into a `shell.nix` file next to your `stack.yaml` (replace GHC version as indicated in the comment):
```nix
with (import <nixpkgs> {});
let
  # Needs NUR from https://github.com/nix-community/NUR
  ghc = nur.repos.mpickering.ghc.ghc863; # Keep in sync with the GHC version defined by stack.yaml!
in
  haskell.lib.buildStackProject {
    inherit ghc;
    name = "myEnv";
    # Put compile-time system depenencies of your project in here:
    nativeBuildInputs = [ ];
    # Put run-time system depenencies of your project in here:
    buildInputs = [ ];
  }
```
