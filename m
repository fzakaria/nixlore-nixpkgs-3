From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 27 Jul 2019 21:45:14 +0000
Message-ID: <65360.c515715686@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515715686
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm

```diff
diff --git a/frontends/gtk/gui.c b/frontends/gtk/gui.c
index 3163be16d..143a1041b 100644
--- a/frontends/gtk/gui.c
+++ b/frontends/gtk/gui.c
@@ -200,15 +200,11 @@ static nserror set_defaults(struct nsoption_s *defaults)
 		nsoption_setnull_charp(downloads_directory, strdup(fname));
 	}
 
-	/* default path to certificates */
-	nsoption_setnull_charp(ca_path, strdup("/etc/ssl/certs"));
-
 	if ((nsoption_charp(cookie_file) == NULL) ||
 	    (nsoption_charp(cookie_jar) == NULL) ||
 	    (nsoption_charp(url_file) == NULL) ||
 	    (nsoption_charp(hotlist_path) == NULL) ||
-	    (nsoption_charp(downloads_directory) == NULL) ||
-	    (nsoption_charp(ca_path) == NULL)) {
+	    (nsoption_charp(downloads_directory) == NULL)) {
 		NSLOG(netsurf, INFO,
 		      "Failed initialising default resource paths");
 		return NSERROR_BAD_PARAMETER;
```

Testing with https://badssl.com/ seems to indicate that it works as expected that way. Still looking into it and will try to get in touch with upstream to see if it makes sense to drop the default, considering this is how `framebuffer` works.

* * *

EDIT: here's an strace showing it indeed looks to the `ca-bundle` with that patch.

```strace
~/tmp/nixpkgs/nixpkgs $ grep '/etc/ssl' netsurf.strace
21571 openat(AT_FDCWD, "/nix/store/029i3gc3a26wwddjiiszyzqc4kbxq9q0-openssl-1.0.2s/etc/ssl/openssl.cnf", O_RDONLY) = 5
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 14
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 19
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 19
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 19
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 19
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 19
21571 openat(AT_FDCWD, "/nix/store/mdzqf7m3kkzbq72ycnhlrg3pnj3x71gf-nss-cacert-3.44.1/etc/ssl/certs/ca-bundle.crt", O_RDONLY) = 19
```
