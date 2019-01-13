From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: leave thunderbolt rule alone, it's builtin
Date: Sun, 13 Jan 2019 23:31:14 +0000
Message-ID: <53905.patch.e66e24e0005c@nixpkgs.nixlore.dev>
In-Reply-To: <53905@nixpkgs.nixlore.dev>
References: <53905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53905/commits/e66e24e0005ca94ca8ba22986a4ed6c05d2c5a7b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager/fix-paths.patch | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/tools/networking/network-manager/fix-paths.patch b/pkgs/tools/networking/network-manager/fix-paths.patch
index 8a0e9df9ed88..949608095528 100644
--- a/pkgs/tools/networking/network-manager/fix-paths.patch
+++ b/pkgs/tools/networking/network-manager/fix-paths.patch
@@ -22,17 +22,6 @@
 +PROGRAM="@shell@ -c '@ethtool@/bin/ethtool -i $1 | @coreutils@/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}", RESULT=="?*", ENV{ID_NET_DRIVER}="%c"
  
  LABEL="nm_drivers_end"
---- a/data/90-nm-thunderbolt.rules
-+++ b/data/90-nm-thunderbolt.rules
-@@ -5,7 +5,7 @@
- 
- # Load he thunderbolt-net driver if we a device of type thunderbolt_xdomain
- # is added.
--SUBSYSTEM=="thunderbolt", ENV{DEVTYPE}=="thunderbolt_xdomain", RUN{builtin}+="kmod load thunderbolt-net"
-+SUBSYSTEM=="thunderbolt", ENV{DEVTYPE}=="thunderbolt_xdomain", RUN{builtin}+="@kmod@/bin/kmod load thunderbolt-net"
- 
- # For all thunderbolt network devices, we want to enable link-local configuration
- SUBSYSTEM=="net", ENV{ID_NET_DRIVER}=="thunderbolt-net", ENV{NM_AUTO_DEFAULT_LINK_LOCAL_ONLY}="1"
 --- a/data/NetworkManager.service.in
 +++ b/data/NetworkManager.service.in
 @@ -8,7 +8,7 @@
