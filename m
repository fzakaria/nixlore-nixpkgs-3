From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! plemora: init at 1.0.0
Date: Sat, 29 Jun 2019 19:36:26 +0000
Message-ID: <63930.patch.09b51804d94c@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930/commits/09b51804d94c0a6105b62ad2d2c9dae1164ab46e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plemora/default.nix | 40 -----------------------
 pkgs/servers/web-apps/pleroma/default.nix | 40 +++++++++++++++++++++++
 2 files changed, 40 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/plemora/default.nix
 create mode 100644 pkgs/servers/web-apps/pleroma/default.nix

diff --git a/pkgs/servers/web-apps/plemora/default.nix b/pkgs/servers/web-apps/plemora/default.nix
deleted file mode 100644
index 6abe9b5aa59d..000000000000
--- a/pkgs/servers/web-apps/plemora/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv
-, pkgs
-, lib
-, buildMix
-, fetchgit
-, git
-, ... }:
-
-buildMix rec {
-  name    = "pleroma";
-  version = "1.0.0";
-
-  src = fetchgit {
-    url = "https://git.pleroma.social/pleroma/pleroma/";
-    rev = "v${version}";
-    sha256 = "0bgdzbl7jd9lk7amnadpwy2fsqchz2vls3qymllgl917gn6a7r2j";
-  };
-
-  nativeBuildInputs = [ git ]; # does not work as expected
-
-  meta = with lib; {
-    homepage        = "https://git.pleroma.social";
-    maintainer      = [ maintainers.matthiasbeyer ];
-    license         = stdenv.lib.licenses.agpl3;
-    description     = "microblogging server software";
-    longDescription = ''
-      Pleroma is a microblogging server software that can federate (= exchange
-      messages with) other servers that support the same federation standards
-      (OStatus and ActivityPub). What that means is that you can host a server
-      for yourself or your friends and stay in control of your online identity,
-      but still exchange messages with people on larger servers. Pleroma will
-      federate with all servers that implement either OStatus or ActivityPub,
-      like Friendica, GNU Social, Hubzilla, Mastodon, Misskey, Peertube, and
-      Pixelfed.
-
-      Pleroma is written in Elixir, high-performance and can run on small
-      devices like a Raspberry Pi.
-    '';
-  };
-}
diff --git a/pkgs/servers/web-apps/pleroma/default.nix b/pkgs/servers/web-apps/pleroma/default.nix
new file mode 100644
index 000000000000..6abe9b5aa59d
--- /dev/null
+++ b/pkgs/servers/web-apps/pleroma/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, pkgs
+, lib
+, buildMix
+, fetchgit
+, git
+, ... }:
+
+buildMix rec {
+  name    = "pleroma";
+  version = "1.0.0";
+
+  src = fetchgit {
+    url = "https://git.pleroma.social/pleroma/pleroma/";
+    rev = "v${version}";
+    sha256 = "0bgdzbl7jd9lk7amnadpwy2fsqchz2vls3qymllgl917gn6a7r2j";
+  };
+
+  nativeBuildInputs = [ git ]; # does not work as expected
+
+  meta = with lib; {
+    homepage        = "https://git.pleroma.social";
+    maintainer      = [ maintainers.matthiasbeyer ];
+    license         = stdenv.lib.licenses.agpl3;
+    description     = "microblogging server software";
+    longDescription = ''
+      Pleroma is a microblogging server software that can federate (= exchange
+      messages with) other servers that support the same federation standards
+      (OStatus and ActivityPub). What that means is that you can host a server
+      for yourself or your friends and stay in control of your online identity,
+      but still exchange messages with people on larger servers. Pleroma will
+      federate with all servers that implement either OStatus or ActivityPub,
+      like Friendica, GNU Social, Hubzilla, Mastodon, Misskey, Peertube, and
+      Pixelfed.
+
+      Pleroma is written in Elixir, high-performance and can run on small
+      devices like a Raspberry Pi.
+    '';
+  };
+}
