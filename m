From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rstudio qt error
Date: Mon, 22 Oct 2018 13:22:11 +0000
Message-ID: <48826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48826
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

RStudio does't start. (See also on [Discourse](https://discourse.nixos.org/t/rstudio-doesnt-start/1119))

### Steps to reproduce

Create a `default.nix` as follows:
```
with import <nixpkgs> {};
let
  my-R-packages = with rPackages; [ mongolite ]; 
  R-with-my-packages = rWrapper.override{ packages = with rPackages; my-R-packages; };
  RStudio-with-my-packages = rstudioWrapper.override{ packages = with rPackages; my-R-packages; };
in stdenv.mkDerivation {
  name = "feeds";
  buildInputs = [ R-with-my-packages RStudio-with-my-packages ];
}
```
Then
```
nix-shell
```
Then this happens:
```
[nix-shell:~/test]$ rstudio
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114, nixos-unstable-18.09pre149415.8395f9aa85e, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48826
