From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] mailcatcher: pin ruby to 3.4
Date: Wed, 03 Jun 2026 06:03:48 +0000
Message-ID: <527421.patch.62a07ed01193@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/62a07ed011937497dea76a2f8a4591d24777fad3
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060348.oDdfGJYgaslRgda8vYLWry0XTP9pLf0tHOC2W2gAaDw@z>

---
 pkgs/by-name/ma/mailcatcher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailcatcher/package.nix b/pkgs/by-name/ma/mailcatcher/package.nix
index 9b1bc86bc080..e1d0f7939341 100644
--- a/pkgs/by-name/ma/mailcatcher/package.nix
+++ b/pkgs/by-name/ma/mailcatcher/package.nix
@@ -1,5 +1,5 @@
 {
-  ruby,
+  ruby_3_4,
   lib,
   bundlerApp,
   bundlerUpdateScript,
@@ -8,6 +8,7 @@
 
 bundlerApp {
   pname = "mailcatcher";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [
     "mailcatcher"
