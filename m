From: "Cillian de Roiste" <deroiste@syslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS Manual: Container Networking with NM
Date: Thu, 10 Nov 2016 22:00:05 +0000
Message-ID: <20319.patch.c9b0e88c0b25@nixpkgs.nixlore.dev>
In-Reply-To: <20319@nixpkgs.nixlore.dev>
References: <20319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20319/commits/c9b0e88c0b250b26a64d8d68e325f6a2e962c1d0
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Network Manager calls dhclient on container interfaces and fails
which locks you out of the container after a few seconds, unless
you tell it not to manage these interfaces.
---
 nixos/doc/manual/administration/container-networking.xml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/doc/manual/administration/container-networking.xml b/nixos/doc/manual/administration/container-networking.xml
index 1b1576d3babe..d89d262eff4e 100644
--- a/nixos/doc/manual/administration/container-networking.xml
+++ b/nixos/doc/manual/administration/container-networking.xml
@@ -47,4 +47,12 @@ where <literal>eth0</literal> should be replaced with the desired
 external interface. Note that <literal>ve-+</literal> is a wildcard
 that matches all container interfaces.</para>
 
+<para>If you are using Network Manager, you need to explicitly prevent
+it from managing container interfaces:
+
+<programlisting>
+networking.networkmanager.unmanaged = [ "interface-name:ve-*" ];
+</programlisting>
+</para>
+
 </section>
