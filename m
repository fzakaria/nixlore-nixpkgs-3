From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:27 +0000
Message-ID: <47856.patch.bbedb23ec8b0@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/bbedb23ec8b0e953807c94e0b3db7667cc7139ca
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ossec/no-root.patch | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/ossec/no-root.patch b/pkgs/tools/security/ossec/no-root.patch
index ea6e9c54a9ae..5b76b2b222dc 100644
--- a/pkgs/tools/security/ossec/no-root.patch
+++ b/pkgs/tools/security/ossec/no-root.patch
@@ -139,11 +139,11 @@ diff -Naur ossec-hids-2.6-orig/src/InstallAgent.sh ossec-hids-2.6/src/InstallAge
 +echo chmod 700 ${DIR}/.ssh
  
  
- # For the /var/run
--chmod 770 ${DIR}/var/run
--chown root:${GROUP} ${DIR}/var/run
-+echo chmod 770 ${DIR}/var/run
-+echo chown root:${GROUP} ${DIR}/var/run
+ # For the /run
+-chmod 770 ${DIR}/run
+-chown root:${GROUP} ${DIR}/run
++echo chmod 770 ${DIR}/run
++echo chown root:${GROUP} ${DIR}/run
  
  
  # Moving the binary files
