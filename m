From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: cleanup s3tc + make gallium-xa pkg-config optional
Date: Thu, 18 Jul 2019 21:50:14 +0000
Message-ID: <65039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65039
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1. See this thread, it seems the s3tc stuff can be removed entirely: https://github.com/NixOS/nixpkgs/pull/65017

2. When only certain gallium drivers are built, the gallium-xa state tracker is not built. The derivation fails to build because it unconditionally expects to be able to move the pkg-config for the xa tracker. I think it's here: https://github.com/NixOS/nixpkgs/blob/d7ef88bc38dfa5ec7d7d640d4e1cf406590554ba/pkgs/development/libraries/mesa/default.nix#L173

   ```
   stripping (with command strip and flags -S) in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa/lib
   patching script interpreter paths in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa
   checking for references to /build/ in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa...
   substitute(): ERROR: file '/nix/store/rpglpf0b6lhn6yzd8j320m9y6nnqhxhs-mesa-19.1.1-dev/lib/pkgconfig/xatracker.pc' does not exist
   builder for '/nix/store/g55qi27yba1kvj1h6lighr8q2jxfh29l-mesa-19.1.1.drv' failed with exit code 1
   ```

These changes will both trigger massive rebuilds.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65039
