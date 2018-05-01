From: "seese" <seeseost@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildbot: disable tests because of TimeoutErrors - only on aarch64
Date: Tue, 01 May 2018 18:52:49 +0000
Message-ID: <39826.patch.7c06921af501@nixpkgs.nixlore.dev>
In-Reply-To: <39826@nixpkgs.nixlore.dev>
References: <39826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39826/commits/7c06921af5019943ec7e2b8c10a15f27c38e4f4a
X-GitHub-Login: seese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/buildbot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
index 98adaf1c1aa1..ae540104df3a 100644
--- a/pkgs/development/tools/build-managers/buildbot/default.nix
+++ b/pkgs/development/tools/build-managers/buildbot/default.nix
@@ -76,6 +76,9 @@ let
       ./skip_test_linux_distro.patch
     ];
 
+    # TimeoutErrors on slow machines -> aarch64
+    doCheck = !stdenv.isAarch64;
+
     postPatch = ''
       substituteInPlace buildbot/scripts/logwatcher.py --replace '/usr/bin/tail' "$(type -P tail)"
     '';
