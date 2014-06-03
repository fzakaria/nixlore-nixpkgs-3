From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC in packageOverrides
Date: Tue, 03 Jun 2014 13:24:47 +0000
Message-ID: <2817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unresolved discussion on ML: https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg11889.html
```
  packageOverrides = pkgs_: with pkgs_; {
    testgcc2 = pkgs_.gcc;
  };
```
```
% nix-instantiate '<nixpkgs>' -A gcc
warning: you did not specify `--add-root'; the result might be removed by the garbage collector
/nix/store/993glmz6hxbld0ry81jwv7c3z7cgaz68-gcc-wrapper-4.8.2.drv

% nix-instantiate '<nixpkgs>' -A testgcc2
warning: you did not specify `--add-root'; the result might be removed by the garbage collector
/nix/store/41nacbfpr8jzsk3k03jjlqb2r2xis5gf-gcc-wrapper-4.8.2.drv
```
Note that regular packages in packageOverrides do NOT cause such problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2817
