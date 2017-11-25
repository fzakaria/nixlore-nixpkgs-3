From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nghttp2: 1.24.0 -> 1.28.0
Date: Sat, 25 Nov 2017 20:38:10 +0000
Message-ID: <32040.patch.c091b73679cf@nixpkgs.nixlore.dev>
In-Reply-To: <32040@nixpkgs.nixlore.dev>
References: <32040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32040/commits/c091b73679cf263bbc4e7477a3cd962c7a092131
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nghttp2/default.nix | 61 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/servers/http/nghttp2/default.nix

diff --git a/pkgs/servers/http/nghttp2/default.nix b/pkgs/servers/http/nghttp2/default.nix
new file mode 100644
index 000000000000..d438d0e24357
--- /dev/null
+++ b/pkgs/servers/http/nghttp2/default.nix
@@ -0,0 +1,61 @@
+{ stdenv, fetchurl, pkgconfig, cunit, tzdata
+, openssl , libev, zlib, c-ares, libxml2, jansson, jemalloc, systemd ? null
+}:
+
+let
+  inherit (stdenv.lib) optional;
+in
+
+stdenv.mkDerivation rec {
+  name = "nghttp2-${version}";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://github.com/nghttp2/nghttp2/releases/download/v${version}/nghttp2-${version}.tar.xz";
+    sha256 = "13gxk72manbmaaf3mahvihfw71zas1m7z8j2bs9s7v2dc403yv0d";
+  };
+
+  # https://nghttp2.org/documentation/package_README.html#requirements
+  nativeBuildInputs = [ pkgconfig cunit ];
+  buildInputs = [ openssl libev zlib c-ares libxml2 jansson jemalloc ]
+    ++ optional stdenv.isLinux systemd.dev;  # for systemd support in nghttpx
+
+  configureFlags = [
+    "--enable-app"  # automatic but better be explicit
+    "--with-jemalloc"
+    "--enable-hpack-tools"
+    "--disable-examples"
+    "--disable-python-bindings"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true; # needs TZDIR to be set otherwise test util_localtime_date will fail
+  preCheck = ''
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
+
+  postInstall = ''
+    install -Dm555 contrib/tlsticketupdate.go $out/share/nghttp2/
+    install -Dm444 contrib/nghttpx.service $out/share/nghttp2/
+    install -Dm444 nghttpx.conf.sample $out/share/nghttp2/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://nghttp2.org/;
+    description = "A C implementation of the HyperText Transfer Protocol version 2";
+    longDescription = ''
+      nghttp2 provides the following tools:
+      * nghttp: an HTTP/2 client
+      * nghttpd: an HTTP/2 server
+      * nghttpx: a reverse or forward proxy for HTTP/2 and HTTP/1
+      * h2load: a benchmarking tool for HTTP/2 and SPDY server
+      * deflatehd and inflatehd : command-line HPACK headers compression and decompression tools
+
+      NOTE: the C library and its development files are available in the "libnghttp2" package.
+    '';
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ c0bw3b wkennington ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ceaa170dd026..61cf6d8fdb05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11690,6 +11690,8 @@ with pkgs;
 
   neard = callPackage ../servers/neard { };
 
+  nghttp2 = callPackage ../servers/http/nghttp2 { };
+
   nginx = nginxStable;
 
   nginxStable = callPackage ../servers/http/nginx/stable.nix {
