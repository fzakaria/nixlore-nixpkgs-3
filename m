From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting container a second time breaks
Date: Mon, 24 Nov 2014 21:41:49 +0000
Message-ID: <4989.c64269826@nixpkgs.nixlore.dev>
In-Reply-To: <4989@nixpkgs.nixlore.dev>
References: <4989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4989#issuecomment-64269826
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd master contains pretty much the same patch. They fixed it in git://anongit.freedesktop.org/systemd/systemd 1ab19cb167b32967556eefd8f6d3df0e3de7d67d
```
commit 1ab19cb167b32967556eefd8f6d3df0e3de7d67d
Author: Dave Reisner <dreisner@archlinux.org>
Date:   Wed Oct 29 13:32:43 2014 -0400

    nspawn: ignore EEXIST when creating mount point

    A combination of commits f3c80515c and 79d80fc14 cause nspawn to
    silently fail with a commandline such as:

      # systemd-nspawn -D /build/extra-x86_64 --bind=/usr

    strace shows the culprit:

      [pid 27868] writev(2, [{"Failed to create mount point /build/extra-x86_64/usr: File exists", 82}, {"\n", 1}], 2) = 83

diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
index b6d9bc6..d88987a 100644
--- a/src/nspawn/nspawn.c
+++ b/src/nspawn/nspawn.c
@@ -758,7 +758,7 @@ static int mount_binds(const char *dest, char **l, bool ro) {
                  * and char devices. */
                 if (S_ISDIR(source_st.st_mode)) {
                         r = mkdir_label(where, 0755);
-                        if (r < 0) {
+                        if (r < 0 && errno != EEXIST) {
                                 log_error("Failed to create mount point %s: %s", where, strerror(-r));

                                 return r;
```
The patch is functionally equivalent, as mkdir_label returns -errno if mkdir returns an error.
