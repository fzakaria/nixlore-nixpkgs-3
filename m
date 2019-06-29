From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] plemora: init at 1.0.0
Date: Sat, 29 Jun 2019 19:36:22 +0000
Message-ID: <63930.patch.a6d1add10658@nixpkgs.nixlore.dev>
In-Reply-To: <63930@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930/commits/a6d1add10658ba5d386c347a50a946f891b737c9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/web-apps/plemora/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/servers/web-apps/plemora/default.nix

diff --git a/pkgs/servers/web-apps/plemora/default.nix b/pkgs/servers/web-apps/plemora/default.nix
new file mode 100644
index 000000000000..9ac8de116cb4
--- /dev/null
+++ b/pkgs/servers/web-apps/plemora/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, pkgs, lib, buildMix, fetchgit, ... }:
+
+buildMix rec {
+  name    = "plemora";
+  version = "1.0.0";
+
+  src = fetchgit {
+    url = "https://git.pleroma.social/pleroma/pleroma/";
+    rev = "v${version}";
+    sha256 = "811263f061ba677bda3e0d7f8884730eb51c14d7bc6526647c46cce659f1b054";
+  };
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54f2cab11d48..d766628b9c64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1772,6 +1772,10 @@ in
 
   playerctl = callPackage ../tools/audio/playerctl { };
 
+  plemora = callPackage ../servers/web-apps/plemora {
+    buildMix = beamPackages.buildMix;
+  };
+
   ps_mem = callPackage ../tools/system/ps_mem { };
 
   psstop = callPackage ../tools/system/psstop { };
