From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] sheepdog: Add preconfigure step to run autogen.sh that creates the configure script
Date: Mon, 02 Oct 2017 16:34:19 +0000
Message-ID: <30025.patch.b2ae7f1c0f97@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/b2ae7f1c0f974289a691c85d410689ef79a8c81e
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index a96421062144..1306352d6b17 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     fcgi
   ];
 
+  preConfigure = "./autogen.sh";
+
   configureFlags = [
     "--enable-systemd"
     "--enable-corosync"
