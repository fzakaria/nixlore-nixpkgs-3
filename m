From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TexLive with biber fails to build on darwin
Date: Sun, 08 Mar 2020 06:24:42 +0000
Message-ID: <82034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82034
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to build a combined TexLive that includes Biber (e.g. `texlive.combined.scheme-full`) results in failure on darwin. This seems to be the relevant error:
```
error: install_name_tool: can't open file: /nix/store/z8s6c3ygxj2g30b8jbsglb4d403f4m4g-perl5.30.1-Text-BibTeX-0.88/lib/perl5/site_perl/5.30.1/darwin-2level/auto/Text/BibTeX/BibTeX.bundle (No such file or directory)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-build texlive-biber.nix`, where

   ``` nix
   # texlive-biber.nix

   with import <nixpkgs> { };
   texlive.combine { inherit (texlive) scheme-basic biber; }
   ```
**Expected behavior**
The build should succeed.

**Additional context**
The build succeeds in the example above if `biber` is omitted. Other schemes that include Biber, like `scheme-full`, fail with the same error.

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.3.0, macOS 10.15.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(matt): `"darwin, home-manager, nixpkgs-20.09pre215991.93ba4ecd586"`
 - nixpkgs: `/Users/matt/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82034
