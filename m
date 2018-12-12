From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/46] nixos/mighttpd2: /var/run -> /run
Date: Wed, 12 Dec 2018 17:48:30 +0000
Message-ID: <51918.patch.65710d1df572@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918/commits/65710d1df57275d82793bc8812f742a383cc552a
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/mighttpd2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/mighttpd2.nix b/nixos/modules/services/web-servers/mighttpd2.nix
index 4e7082c67690..f9b1a8b6ccce 100644
--- a/nixos/modules/services/web-servers/mighttpd2.nix
+++ b/nixos/modules/services/web-servers/mighttpd2.nix
@@ -22,7 +22,7 @@ in {
         User: root
         # If available, "nobody" is much more secure for Group:.
         Group: root
-        Pid_File: /var/run/mighty.pid
+        Pid_File: /run/mighty.pid
         Logging: Yes # Yes or No
         Log_File: /var/log/mighty # The directory must be writable by User:
         Log_File_Size: 16777216 # bytes
