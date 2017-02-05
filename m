From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callCabal2nix: provide fallback name
Date: Sun, 05 Feb 2017 18:39:31 +0000
Message-ID: <22427.c277539157@nixpkgs.nixlore.dev>
In-Reply-To: <22427@nixpkgs.nixlore.dev>
References: <22427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22427#issuecomment-277539157
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. this doesn't quite work for me. When `src` a `/nix/store/` path (like when calling `callCabal2nix` on `"pkgs.fetchFromGitHub {...} + "/tools"`, then this fails with an error like:

```
while evaluating the derivation attribute ‘name’ at /home/k/q/nixpkgs.git/pkgs/development/haskell-modules/default.nix:64:13:
the string ‘cabal2nix-tools’ is not allowed to refer to a store path (such as ‘!out!/nix/store/8ddkgk5wfxycarz4aqliyn2glrhmmnjd-gtk2hs-eee61d84edf1dd44f8d380d7d7cae2405de50124-src.drv’), at /nix/store/jj3kq2dmllvkqwwbhnmzbk9hfgncdbvl-nix-1.11.6/share/nix/corepkgs/derivation.nix:8:12
```
