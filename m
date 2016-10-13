From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] neutron: write test temp files to $PWD instead of /tmp/
Date: Thu, 13 Oct 2016 20:29:38 +0000
Message-ID: <19529.patch.06ba7bbf06d0@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/06ba7bbf06d0c2ce01148d8db24e24e6149dbf7f
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/openstack/neutron.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/openstack/neutron.nix b/pkgs/applications/virtualization/openstack/neutron.nix
index ac839d9f9143..43e209b59974 100644
--- a/pkgs/applications/virtualization/openstack/neutron.nix
+++ b/pkgs/applications/virtualization/openstack/neutron.nix
@@ -31,6 +31,9 @@ pythonPackages.buildPythonApplication rec {
   prePatch = ''
     echo "graft neutron" >> MANIFEST.in
     substituteInPlace etc/neutron/rootwrap.d/dhcp.filters --replace "/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq"
+    mkdir $PWD/tmp
+    substituteInPlace neutron/tests/unit/agent/l3/test_dvr_local_router.py --replace "/tmp" "$PWD/tmp"
+    substituteInPlace neutron/tests/unit/agent/l3/test_dvr_fip_ns.py --replace "/tmp" "$PWD/tmp"
   '';
   patches = [ ./neutron-iproute-4.patch ];
 
