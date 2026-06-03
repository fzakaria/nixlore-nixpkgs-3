From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] asmrepl: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:47 +0000
Message-ID: <527421.patch.8383b9cc52b9@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/8383b9cc52b9189773b1db7e722160fe674960f2
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmrepl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/asmrepl/package.nix b/pkgs/by-name/as/asmrepl/package.nix
index 68e529641082..07f9fdeadc5f 100644
--- a/pkgs/by-name/as/asmrepl/package.nix
+++ b/pkgs/by-name/as/asmrepl/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "asmrepl";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "asmrepl" ];
 
