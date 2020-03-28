From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't nuke all build information in opencv, consistency
Date: Sat, 28 Mar 2020 14:00:00 +0000
Message-ID: <83595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83595
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/54a0e269b390ed436f19cf66a74cc757eac8c84f/pkgs/development/libraries/opencv/4.x.nix#L188
https://github.com/NixOS/nixpkgs/blob/9ec439e009098b3132848c525a033a602f74faed/pkgs/development/libraries/opencv/3.x.nix#L173
and
https://github.com/NixOS/nixpkgs/blob/d83420f5e181a27919395a8a8b74e3604dbd5407/pkgs/development/libraries/opencv/default.nix#L35

destroy the build information for OpenCV 4, 3, and 2, respectively, which can be retrieved at runtime. The mangling is done to reduce closure size. Doing it this way is bad because it makes debugging dependency problems harder (e.g. https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-605446102).

Furthermore I cannot see a reason why the method for OpenCV2 is different from the method used for 3 and 4; OpenCV appears to use the same CMake based generation for all 3 versions.

It has been suggested that nukeReferences (https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/nuke-references) might be a better way to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83595
