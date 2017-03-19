From: "Michael Walker" <mike@barrucadu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsftpd: Expose the no_anon_password flag.
Date: Sun, 19 Mar 2017 02:00:43 +0000
Message-ID: <24040.patch.b29bc8d41c2b@nixpkgs.nixlore.dev>
In-Reply-To: <24040@nixpkgs.nixlore.dev>
References: <24040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24040/commits/b29bc8d41c2b2e4013fe7528cc8db9ee38847d8c
X-GitHub-Login: barrucadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/vsftpd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
index deff645d9bfd..6b3d658bd852 100644
--- a/nixos/modules/services/networking/vsftpd.nix
+++ b/nixos/modules/services/networking/vsftpd.nix
@@ -37,6 +37,9 @@ let
     (yesNoOption "anonymousUser" "anonymous_enable" false ''
       Whether to enable the anonymous FTP user.
     '')
+    (yesNoOption "anonymousUserNoPassword" "no_anon_password" false ''
+      Whether to disable the password for the anonymous FTP user.
+    '')
     (yesNoOption "localUsers" "local_enable" false ''
       Whether to enable FTP for local users.
     '')
