From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Remove service options which could be covered by extraConfig
Date: Tue, 21 Nov 2017 20:53:30 +0000
Message-ID: <31910.patch.c0e77c0e789c@nixpkgs.nixlore.dev>
In-Reply-To: <31910@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910/commits/c0e77c0e789cee1b218d51cdea7f9a267dbdf5c7
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zeronet.nix | 281 +-----------------
 1 file changed, 1 insertion(+), 280 deletions(-)

diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index 427691cc181c..b2f4f77bc3e5 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -43,48 +43,9 @@ let
   + (ifNotNull cfg.workers
                "workers = ${cfg.workers}")
 
-  + (ifNotNull cfg.fileserverIp
-               "fileserver_ip = ${cfg.fileserverIp}")
-
-  + (ifNotNull cfg.fileserverPort
-               "fileserver_port = ${cfg.fileserverPort}")
-
-  + (ifNotNull cfg.ipLocal
-               "ip_local = ${cfg.IpLocal}")
-
-  + (ifNotNull cfg.disableUdp
-               "disable_udp = true")
-
-  + (ifNotNull cfg.proxy
-               "proxy = ${cfg.proxy}")
-
   + (ifNotNull cfg.bind
                "bind = ${cfg.bind}")
 
-  + (ifNotNull cfg.ipExternal
-               "ip_external = ${cfg.ipExternal}")
-
-  + (ifNotNull cfg.trackers
-               "trackers = ${cfg.trackers}")
-
-  + (ifNotNull cfg.trackersFile
-               "trackers_file = ${cfg.trackersFile}")
-
-  + (ifNotNull cfg.useOpenssl
-               "use_openssl = ${cfg.useOpenssl}")
-
-  + (ifNotNull cfg.disableDb
-               "disable_db = ${cfg.disableDb}")
-
-  + (ifNotNull cfg.disableEncryption
-               "disable_encryption = ${xdf.disableEncryption}")
-
-  + (ifNotNull cfg.disableSslcompression
-               "disable_sslcompression = ${cfg.disableSslcompression}")
-
-  + (ifNotNull cfg.keepSslCert
-               "keep_ssl_cert = ${cfg.keepSslCert}")
-
   + (ifNotNull cfg.maxFilesOpened
                "max_files_opened = ${cfg.maxFilesOpened}")
 
@@ -94,51 +55,6 @@ let
   + (ifNotNull cfg.useTempfiles
                "use_tempfiles = ${cfg.useTempfiles}")
 
-  + (ifNotNull cfg.streamDownloads
-               "stream_downloads = ${cfg.streamDownloads}")
-
-  + (ifNotNull cfg.msgpackPurepython
-               "msgpack_purepython = ${cfg.msgpackPurepython}")
-
-  + (ifNotNull cfg.fixFloatDecimals
-               "fix_float_decimals = ${cfg.fixFloatDecimals}")
-
-  + (ifNotNull cfg.dbMode
-               "db_mode = ${cfg.dbMode}")
-
-  + (ifNotNull cfg.downloadOptional
-               "download_optional = ${cfg.downloadOptional}")
-
-  + (ifNotNull cfg.coffeescriptCompiler
-               "coffeescript_compiler = ${cfg.coffeescriptCompiler}")
-
-  + (ifNotNull cfg.tor
-               "tor = ${cfg.tor}")
-
-  + (ifNotNull cfg.torController
-               "tor_controller = ${cfg.torController}")
-
-  + (ifNotNull cfg.torProxy
-               "tor_proxy = ${cfg.torProxy}")
-
-  + (ifNotNull cfg.torPassword
-               "tor_password = ${cfg.torPassword}")
-
-  + (ifNotNull cfg.torHsLimit
-               "tor_hs_limit = ${cfg.torHsLimit}")
-
-  + (ifNotNull cfg.bitResolver
-               "bit_resolver = ${cfg.bitResolver}")
-
-  + (ifNotNull cfg.optionalLimit
-               "optional_limit = ${cfg.optionalLimit}")
-
-  + (ifNotNull cfg.pinBigfile
-               "pin_bigfile = ${cfg.pinBigfile}")
-
-  + (ifNotNull cfg.autodownloadBigfileSizeLimit
-               "autodownload_bigfile_size_limit = ${cfg.autodownloadBigfileSizeLimit}")
-
   + cfg.extraConfig;
 
 in
@@ -196,6 +112,7 @@ in
           plain text)
           '';
         };
+
         uiPort = mkOption {
           type = types.nullOr types.str;
           default = null;
@@ -259,41 +176,6 @@ in
           '';
         };
 
-        fileserverIp = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        fileserverPort = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        ipLocal = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        disableUdp = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        proxy = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
         bind = mkOption {
           type = types.nullOr types.str;
           default = null;
@@ -301,62 +183,6 @@ in
           '';
         };
 
-        ipExternal = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        trackers = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        trackersFile = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        useOpenssl = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        disableDb = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        disableEncryption = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        disableSslcompression = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        keepSslCert = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
         maxFilesOpened = mkOption {
           type = types.nullOr types.str;
           default = null;
@@ -378,111 +204,6 @@ in
           '';
         };
 
-        streamDownloads = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        msgpackPurepython = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        fixFloatDecimals = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        dbMode = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        downloadOptional = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        coffeescriptCompiler = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        tor = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        torController = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        torProxy = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        torPassword = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        torHsLimit = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        bitResolver = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        optionalLimit = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        pinBigfile = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
-        autodownloadBigfileSizeLimit = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-          '';
-        };
-
         extraConfig = mkOption {
           type = types.lines;
           default = "";
