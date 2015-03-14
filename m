From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Disable tests for App::Sqitch module
Date: Sat, 14 Mar 2015 18:08:46 +0000
Message-ID: <6810.patch.6ac1413b88ac@nixpkgs.nixlore.dev>
In-Reply-To: <6810@nixpkgs.nixlore.dev>
References: <6810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6810/commits/6ac1413b88ac72eb6292d738dc194149e0809d75
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0470f7417d35..3d7b6f6df88e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -236,6 +236,7 @@ let self = _self // overrides; _self = with self; {
       StringShellQuote SubExporter TemplateTiny Throwable TryTiny TypeTiny URI
       URIdb libintlperl namespaceautoclean
     ];
+    doCheck = false;  # Can't find home directory.
     meta = {
       homepage = http://sqitch.org/;
       description = "Sane database change management";
