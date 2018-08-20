From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerotierone: replace more ip commands
Date: Mon, 20 Aug 2018 14:38:41 +0000
Message-ID: <45383.patch.4129a0d1e096@nixpkgs.nixlore.dev>
In-Reply-To: <45383@nixpkgs.nixlore.dev>
References: <45383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45383/commits/4129a0d1e0965f17b31f99d196417bb137f930c9
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another place where `ip` is hard-coded to /usr/sbin/ip
---
 pkgs/tools/networking/zerotierone/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index ac7e01482283..bc7125104ce0 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation rec {
       substituteInPlace ./osdep/LinuxEthernetTap.cpp \
         --replace 'execlp("ip",' 'execlp("${iproute}/bin/ip",'
 
+      substituteInPlace ./osdep/ManagedRoute.cpp \
+        --replace '/usr/sbin/ip', '${iproute}/bin/ip'
+
       patchShebangs ./doc/build.sh
       substituteInPlace ./doc/build.sh \
         --replace '/usr/bin/ronn' '${ronn}/bin/ronn' \
