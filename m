From: "Craig Hall" <ch9871@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Tue, 07 May 2019 18:33:15 +0000
Message-ID: <61098.patch.3b0a8c6c62ed@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098/commits/3b0a8c6c62edb453a4e9274a282c3ca9d2f469d7
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert upstream commit 8c85680
This was causing delayed logins at boot waiting on dhcpcd.
Fixes #60900
---
 pkgs/os-specific/linux/systemd/default.nix          |  2 ++
 .../systemd/user-sessions-not-after-network.patch   | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/user-sessions-not-after-network.patch

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 1485d060281f..8ba61566e809 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     sha256 = "0ldyhfxdy4qlgygvpc92wp0qp6p1c9y3rnm77zwbkga48x60d9i8";
   };
 
+  patches = [ ./user-sessions-not-after-network.patch ];
+
   outputs = [ "out" "lib" "man" "dev" ];
 
   nativeBuildInputs =
diff --git a/pkgs/os-specific/linux/systemd/user-sessions-not-after-network.patch b/pkgs/os-specific/linux/systemd/user-sessions-not-after-network.patch
new file mode 100644
index 000000000000..ebf1b9d90138
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/user-sessions-not-after-network.patch
@@ -0,0 +1,13 @@
+diff --git a/units/systemd-user-sessions.service.in b/units/systemd-user-sessions.service.in
+index 6d585eb0a1..4c86ebc37e 100644
+--- a/units/systemd-user-sessions.service.in
++++ b/units/systemd-user-sessions.service.in
+@@ -10,7 +10,7 @@
+ [Unit]
+ Description=Permit User Sessions
+ Documentation=man:systemd-user-sessions.service(8)
+-After=remote-fs.target nss-user-lookup.target network.target
++After=remote-fs.target nss-user-lookup.target
+ 
+ [Service]
+ Type=oneshot
