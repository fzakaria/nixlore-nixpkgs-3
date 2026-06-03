From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] asciidoctor: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:42 +0000
Message-ID: <527421.patch.c8ce8247d370@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/c8ce8247d37096d6390a999dffc1e039a26c6ec3
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciidoctor/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asciidoctor/package.nix b/pkgs/by-name/as/asciidoctor/package.nix
index 88651f1c8d5b..a3e5846eefd6 100644
--- a/pkgs/by-name/as/asciidoctor/package.nix
+++ b/pkgs/by-name/as/asciidoctor/package.nix
@@ -2,9 +2,10 @@
   lib,
   bundlerApp,
   bundlerUpdateScript,
+  ruby_3_4,
 }:
 
-bundlerApp {
+(bundlerApp.override { ruby = ruby_3_4; }) {
   pname = "asciidoctor";
   gemdir = ./.;
 
