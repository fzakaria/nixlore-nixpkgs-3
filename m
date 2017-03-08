From: "Pierre Radermecker" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pepper: add 'pierrer' as a maintainer
Date: Wed, 08 Mar 2017 14:51:09 +0000
Message-ID: <23640.patch.de363e8706e9@nixpkgs.nixlore.dev>
In-Reply-To: <23640@nixpkgs.nixlore.dev>
References: <23640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23640/commits/de363e8706e989dd05afe3ee77633e4d7314d507
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                      | 1 +
 pkgs/tools/admin/salt/pepper/default.nix | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ef64a9b53c6f..d8056063edd2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -383,6 +383,7 @@
   Phlogistique = "Noé Rubinstein <noe.rubinstein@gmail.com>";
   phreedom = "Evgeny Egorochkin <phreedom@yandex.ru>";
   phunehehe = "Hoang Xuan Phu <phunehehe@gmail.com>";
+  pierrer = "Pierre Radermecker <pierrer@pi3r.be>";
   pierron = "Nicolas B. Pierron <nixos@nbp.name>";
   piotr = "Piotr Pietraszkiewicz <ppietrasa@gmail.com>";
   pjbarnoy = "Perry Barnoy <pjbarnoy@gmail.com>";
diff --git a/pkgs/tools/admin/salt/pepper/default.nix b/pkgs/tools/admin/salt/pepper/default.nix
index 3959946b3228..ff9590c79a51 100644
--- a/pkgs/tools/admin/salt/pepper/default.nix
+++ b/pkgs/tools/admin/salt/pepper/default.nix
@@ -10,12 +10,13 @@ python2Packages.buildPythonApplication rec {
     url = "https://github.com/saltstack/pepper/releases/download/${version}/${name}.tar.gz";
     sha256 = "0gf4v5y1kp16i1na4c9qw7cgrpsh21p8ldv9r6b8gdwcxzadxbck";
   };
-  
+
   doCheck = false; # no tests available
 
-  meta = {
+  meta = with lib; {
     description = "A CLI front-end to a running salt-api system";
     homepage = https://github.com/saltstack/pepper;
-    license = lib.licenses.asl20;
+    maintainers = [ maintainers.pierrer ];
+    license = licenses.asl20;
   };
 }
