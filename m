From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] openssh: refresh locale_archive.patch
Date: Mon, 28 Dec 2026 23:21:32 +0000
Message-ID: <608718.patch.ed10b62a365e@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/ed10b62a365eede824587aa346f4fab646f0ad43
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232132.Oh6_NO8_A9jUCTLlATvV1gPCP7hMMUtlHonm43g5BIs@z>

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
