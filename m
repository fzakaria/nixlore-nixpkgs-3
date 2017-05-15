From: "Antonio Malara" <antonio.malara@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] removing the advise to add virtualbox's guest additions in configuration.nix
Date: Mon, 15 May 2017 12:26:28 +0000
Message-ID: <25798.patch.f1ab9f3175c7@nixpkgs.nixlore.dev>
In-Reply-To: <25798@nixpkgs.nixlore.dev>
References: <25798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25798/commits/f1ab9f3175c7b0fabe66115fd9473968a44a32fd
X-GitHub-Login: biappi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because `nixos-generate-config` currently understand it's running under virtualbox, and correctly adds the configuration in `/etc/nixos/hardware-configuration.nix`
---
 .../installation/installing-virtualbox-guest.xml       | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.xml b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
index 8fe61a5fdfdf..ee9680ced397 100644
--- a/nixos/doc/manual/installation/installing-virtualbox-guest.xml
+++ b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
@@ -37,15 +37,7 @@
 </orderedlist>
 
 <para>
-  There are a few modifications you should make in configuration.nix. Enable
-  the virtualbox guest service in the main block:
-</para>
-
-<programlisting>
-virtualisation.virtualbox.guest.enable = true;
-</programlisting>
-
-<para>
+  There are a few modifications you should make in configuration.nix.
   Enable booting:
 </para>
 
