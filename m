From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: fix tunnel forwarding broken in 7.7p1
Date: Mon, 08 Oct 2018 04:41:44 +0000
Message-ID: <48031.patch.adf440c84bd8@nixpkgs.nixlore.dev>
In-Reply-To: <48031@nixpkgs.nixlore.dev>
References: <48031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48031/commits/adf440c84bd8775d8a71cce3885fa97e1cf13242
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses an upstream patch from
https://github.com/openssh/openssh-portable/commit/b81b2d120e9c8a83489e241620843687758925ad

Fixes #48016.
---
 pkgs/tools/networking/openssh/default.nix     |  2 ++
 ...ix-tunnel-forwarding-broken-in-7.7p1.patch | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/openssh/fix-tunnel-forwarding-broken-in-7.7p1.patch

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 04a77176682d..41eab4984063 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
 
   patches =
     [
+      ./fix-tunnel-forwarding-broken-in-7.7p1.patch
+
       ./locale_archive.patch
       ./fix-host-key-algorithms-plus.patch
 
diff --git a/pkgs/tools/networking/openssh/fix-tunnel-forwarding-broken-in-7.7p1.patch b/pkgs/tools/networking/openssh/fix-tunnel-forwarding-broken-in-7.7p1.patch
new file mode 100644
index 000000000000..14f834ca602f
--- /dev/null
+++ b/pkgs/tools/networking/openssh/fix-tunnel-forwarding-broken-in-7.7p1.patch
@@ -0,0 +1,23 @@
+diff --git a/openbsd-compat/port-net.c b/openbsd-compat/port-net.c
+index 7050629c3..bb535626f 100644
+--- a/openbsd-compat/port-net.c
++++ b/openbsd-compat/port-net.c
+@@ -185,7 +185,7 @@ sys_tun_open(int tun, int mode, char **ifname)
+ 	else
+ 		debug("%s: %s mode %d fd %d", __func__, ifr.ifr_name, mode, fd);
+ 
+-	if (ifname != NULL && (*ifname = strdup(ifr.ifr_name)))
++	if (ifname != NULL && (*ifname = strdup(ifr.ifr_name)) == NULL)
+ 		goto failed;
+ 
+ 	return (fd);
+@@ -272,7 +272,7 @@ sys_tun_open(int tun, int mode, char **ifname)
+ 			goto failed;
+ 	}
+ 
+-	if (ifname != NULL && (*ifname = strdup(ifr.ifr_name)))
++	if (ifname != NULL && (*ifname = strdup(ifr.ifr_name)) == NULL)
+ 		goto failed;
+ 
+ 	close(sock);
+
