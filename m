From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plan9port: modify the builder to use the INSTALL script.
Date: Tue, 15 Apr 2014 02:51:10 +0000
Message-ID: <2266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2266
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plan9port ships with an INSTALL script. This commit modifies the
builder to use the script instead of a custom build script. The
commit also adds a patch to build fontsrv, which is otherwise
omitted from the build.

Like the way upstream plan9port installs itself, this package also
installs under ~/.nix-profile/plan9 and one has to add the following
to the shell startup scripts to use it.
PLAN9=~/.nix-profile/plan9 export PLAN9
PATH=$PATH:$PLAN9/bin export PATH

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2266
base-commit: 61cc18c55ff34c1df2360d3709c9cf87bc829be7
