From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] perlPackages.NetNetmask: init at 1.9022
Date: Wed, 18 Oct 2017 15:05:51 +0000
Message-ID: <30542.patch.025055a63c3b@nixpkgs.nixlore.dev>
In-Reply-To: <30542@nixpkgs.nixlore.dev>
References: <30542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30542/commits/025055a63c3b237130ae6704524f4d9cb0824849
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b98a6dff15b6..1ceb1646c5a9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10291,6 +10291,14 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  NetNetmask = buildPerlPackage rec {
+    name = "Net-Netmask-1.9022";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MU/MUIR/modules/${name}.tar.gz";
+      sha256 = "0cqmlcxifh5phb3m6bi5pddv0f235vhjvcr0aipjwxfyyhgrq287";
+    };
+  };
+
   NetOAuth = buildPerlPackage {
     name = "Net-OAuth-0.28";
     src = fetchurl {
