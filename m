From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/78] Hmm, unnecessary
Date: Fri, 01 Jul 2016 19:36:09 +0000
Message-ID: <16654.patch.21368c4c6758@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654/commits/21368c4c67580f6ff245636d4af37d3094a1cd09
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/permissions-wrappers/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/security/permissions-wrappers/default.nix b/nixos/modules/security/permissions-wrappers/default.nix
index 2ec1e91cee9f..af8158aab920 100644
--- a/nixos/modules/security/permissions-wrappers/default.nix
+++ b/nixos/modules/security/permissions-wrappers/default.nix
@@ -22,7 +22,6 @@ let
     , source ? null
     , owner  ? "nobody"
     , group  ? "nogroup"
-    , setcap ? false
     }: ''
       cp ${setcapWrappers}/bin/${program}.wrapper ${permissionsWrapperDir}/${program}
 
@@ -36,13 +35,7 @@ let
       #
       # Only set the capabilities though if we're being told to
       # do so.
-      ${
-      if setcap then
-        ''
-        ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" ${permissionsWrapperDir}/${program}
-        ''
-      else ""
-      }
+      ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" ${permissionsWrapperDir}/${program}
 
       # Set the executable bit
       chmod u+rx,g+x,o+x ${permissionsWrapperDir}/${program}
