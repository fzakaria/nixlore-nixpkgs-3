From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/nginx: add (failing) test for regex captured aliases
Date: Mon, 12 Aug 2019 14:57:19 +0000
Message-ID: <66532.patch.803cc282fa19@nixpkgs.nixlore.dev>
In-Reply-To: <66532@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532/commits/803cc282fa19aeab71dc23e4f515f5c8c7347eca
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index d66d99821c11..c24874f0705f 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -33,6 +33,10 @@ import ./make-test.nix ({ pkgs, ... }: {
         '';
       };
       services.nginx.virtualHosts.localhost = {
+        locations."~ ^/i/(.+)$".alias = "${pkgs.runCommand "testdir" {} ''
+          mkdir "$out"
+          echo test > "$out/hello.html"
+        ''}/$1";
         root = pkgs.runCommand "testdir" {} ''
           mkdir "$out"
           echo hello world > "$out/index.html"
@@ -75,6 +79,10 @@ import ./make-test.nix ({ pkgs, ... }: {
     $webserver->waitForUnit("nginx");
     $webserver->waitForOpenPort("80");
 
+    subtest "check serving regex captured alias paths", sub {
+      $webserver->succeed('curl -v -f http://localhost/i/hello.html');
+    };
+
     subtest "check ETag if serving Nix store paths", sub {
       my $oldEtag = checkEtag;
       $webserver->succeed('${switch}');
