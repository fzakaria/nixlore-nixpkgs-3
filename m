From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] openssh: refresh locale_archive.patch
Date: Thu, 31 Dec 2026 11:25:55 +0000
Message-ID: <609787.patch.ca8064ecdbf4@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/ca8064ecdbf4ab124147aa719a357a2a3f8ec73e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112555.O927kojGvyChTcKAWWyEwN_tNKTfyXDRYIrV3E5-_zU@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/locale_archive.patch | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/openssh/locale_archive.patch b/pkgs/tools/networking/openssh/locale_archive.patch
index 3fe4a21ea47e..cfb27ffaa5b0 100644
--- a/pkgs/tools/networking/openssh/locale_archive.patch
+++ b/pkgs/tools/networking/openssh/locale_archive.patch
@@ -1,10 +1,10 @@
 diff --git i/session.c w/session.c
-index 58826db1..658dd911 100644
+index e32c35c3..da3594ec 100644
 --- i/session.c
 +++ w/session.c
-@@ -1053,6 +1053,10 @@ do_setup_env(struct ssh *ssh, Session *s, const char *shell)
- 	if (getenv("TZ"))
- 		child_set_env(&env, &envsize, "TZ", getenv("TZ"));
+@@ -1057,6 +1057,10 @@ do_setup_env(struct ssh *ssh, Session *s, const char *shell)
+ 		    auth_sock_name);
+ 
  
 +	/* NixOS path to the glibc locale archive, to be set in the systemd job */
 +	if (getenv("LOCALE_ARCHIVE"))
