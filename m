From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] openstack-neutron: mark as broken
Date: Wed, 28 Sep 2016 12:55:52 +0000
Message-ID: <19040.patch.86c9b471a686@nixpkgs.nixlore.dev>
In-Reply-To: <19040@nixpkgs.nixlore.dev>
References: <19040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19040/commits/86c9b471a6864093077ac308f040425fe0a8b44d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/18856
---
 pkgs/applications/virtualization/openstack/neutron.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/openstack/neutron.nix b/pkgs/applications/virtualization/openstack/neutron.nix
index 3371eb428e62..ac839d9f9143 100644
--- a/pkgs/applications/virtualization/openstack/neutron.nix
+++ b/pkgs/applications/virtualization/openstack/neutron.nix
@@ -62,5 +62,8 @@ pythonPackages.buildPythonApplication rec {
     description = "Virtual network service for Openstack";
     license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.linux;
+    # Marked as broken due to needing an update for security issues.
+    # See: https://github.com/NixOS/nixpkgs/issues/18856
+    broken = true;
   };
 }
