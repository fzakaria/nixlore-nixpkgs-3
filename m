From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] setuid-wrappers: provide bin/* symlinks for systemd.services.*.path
Date: Thu, 05 Nov 2015 18:46:50 +0000
Message-ID: <10839.patch.de94984b9e93@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/de94984b9e93d253fe8a45eda290ac9ee0b928f2
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/setuid-wrappers.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/setuid-wrappers.nix b/nixos/modules/security/setuid-wrappers.nix
index 2a289dc402ce..88ea37796029 100644
--- a/nixos/modules/security/setuid-wrappers.nix
+++ b/nixos/modules/security/setuid-wrappers.nix
@@ -107,6 +107,10 @@ in
             chmod 0000 ${wrapperDir}/${program} # to prevent races
             chown ${owner}.${group} ${wrapperDir}/${program}
             chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions}" ${wrapperDir}/${program}
+
+            # compatibility with systemd.services.*.path
+            mkdir -p ${wrapperDir}/bin
+            ln -fs ${wrapperDir}/${program} ${wrapperDir}/bin/${program}
           '';
 
       in stringAfter [ "users" ]
@@ -115,7 +119,7 @@ in
           # programs to be wrapped.
           SETUID_PATH=${config.system.path}/bin:${config.system.path}/sbin
 
-          rm -f ${wrapperDir}/* # */
+          rm -rf ${wrapperDir}/* # */
 
           ${concatMapStrings makeSetuidWrapper setuidPrograms}
         '';
