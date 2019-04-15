From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sndio: init at 1.5.0
Date: Mon, 15 Apr 2019 23:59:09 +0000
Message-ID: <59652.patch.9509f58db892@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652/commits/9509f58db89248605bcf06c93108efb1878eff56
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sndio/default.nix  | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  3 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/sndio/default.nix

diff --git a/pkgs/servers/sndio/default.nix b/pkgs/servers/sndio/default.nix
new file mode 100644
index 000000000000..61f748ef5112
--- /dev/null
+++ b/pkgs/servers/sndio/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, alsaLib }:
+
+stdenv.mkDerivation rec {
+  pname = "sndio";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "http://www.sndio.org/${pname}-${version}.tar.gz";
+    sha256 = "0lyjb962w9qjkm3yywdywi7k2sxa2rl96v5jmrzcpncsfi201iqj";
+  };
+
+  buildInputs = [ alsaLib ];
+
+  outputs = [ "out" "dev" "man" ];
+  setOutputFlags = false;
+
+  postInstall = ''
+    moveToOutput lib $dev
+    moveToOutput include $dev
+    moveToOutput share/man $man
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A small sound server and an audio and MIDI framework, originally part of the OpenBSD project";
+    homepage    = http://www.sndio.org/;
+    license     = licenses.isc;
+    maintainers = with maintainers; [ ajs124 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67aefc86dce9..42f1920055fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14157,6 +14157,9 @@ in
 
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
+  sndio = callPackages ../servers/sndio { };
+  libsndio = sndio.dev;
+
   # PulseAudio daemons
 
   pulseaudio = callPackage ../servers/pulseaudio {
