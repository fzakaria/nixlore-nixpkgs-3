From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ansible_2_6: mark as insecure
Date: Mon, 18 May 2020 00:24:07 +0000
Message-ID: <88038.patch.905b027331a1@nixpkgs.nixlore.dev>
In-Reply-To: <88038@nixpkgs.nixlore.dev>
References: <88038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88038/commits/905b027331a12f53b5a748b36d340c91834f95dd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ansible 2.6 went EOL in 2019/11/06 and several CVEs have since come up.
---
 pkgs/tools/admin/ansible/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index a28b5be6f7ed..731eac0ae3d4 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -33,5 +33,10 @@ rec {
       url = "https://releases.ansible.com/ansible/${pname}-${version}.tar.gz";
       sha256 = "02ra9q2mifyawn0719y78wrbqzik73aymlzwi90fq71jgyfvkkqn";
     };
+
+    meta.knownVulnerabilities = [
+      # https://access.redhat.com/support/policy/updates/ansible-engine
+      "Ansible 2.6 is End-of-Life since 2019/11/06 and affected by multiple CVEs."
+    ];
   }));
 }
