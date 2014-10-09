From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/47] systemd: Build manpages
Date: Thu, 09 Oct 2014 13:58:15 +0000
Message-ID: <4438.patch.84fa62b4f3fe@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438/commits/84fa62b4f3fe4a912174897468b31b0380a85c3a
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 7084ebc5e629..d2144188cc67 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
       "--with-tty-gid=3" # tty in NixOS has gid 3
       "--enable-compat-libs" # get rid of this eventually
       "--disable-tests"
-      "--disable-manpages" # FIXME
 
       "--disable-hostnamed"
       "--disable-networkd" # enable/use eventually
