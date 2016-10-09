From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: always enable with-kerberos on darwin
Date: Sun, 09 Oct 2016 10:39:53 +0000
Message-ID: <19387.patch.1e32c6a205bd@nixpkgs.nixlore.dev>
In-Reply-To: <19387@nixpkgs.nixlore.dev>
References: <19387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19387/commits/1e32c6a205bd37107f81443b888b1daa56bf6392
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23d487a455a8..f4b3b314e758 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2984,7 +2984,7 @@ in
   openssh =
     callPackage ../tools/networking/openssh {
       hpnSupport = false;
-      withKerberos = false;
+      withKerberos = if stdenv.isDarwin then true else false;
       etcDir = "/etc/ssh";
       pam = if stdenv.isLinux then pam else null;
     };
