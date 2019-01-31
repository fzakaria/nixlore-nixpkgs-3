From: "David Smith" <shmish111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add bazel-remote as a go package and a nixos module
Date: Thu, 31 Jan 2019 15:56:34 +0000
Message-ID: <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
In-Reply-To: <54996@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996/commits/37558a2c5c2cfba5e540dab67beeefd6dd6b3c6e
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |   5 +
 nixos/modules/services/misc/bazel-remote.nix | 146 +++++++++++++++++++
 pkgs/servers/bazel-remote/default.nix        |  25 ++++
 pkgs/servers/bazel-remote/deps.nix           |  75 ++++++++++
 pkgs/top-level/all-packages.nix              |   2 +
 5 files changed, 253 insertions(+)
 create mode 100644 nixos/modules/services/misc/bazel-remote.nix
 create mode 100644 pkgs/servers/bazel-remote/default.nix
 create mode 100644 pkgs/servers/bazel-remote/deps.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cf02bc641518..55c7a0a756ae 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5151,4 +5151,9 @@
     github = "mredaelli";
     name = "Massimo Redaelli";
   };
+  shmish111 = {
+    email = "shmish111@gmail.com";
+    github = "shmish111";
+    name = "David Smith";
+  };
 }
diff --git a/nixos/modules/services/misc/bazel-remote.nix b/nixos/modules/services/misc/bazel-remote.nix
new file mode 100644
index 000000000000..b37422ce9c29
--- /dev/null
+++ b/nixos/modules/services/misc/bazel-remote.nix
@@ -0,0 +1,146 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.bazelRemote;
+  condOption = name: value: if value != null then " --${name} ${toString value}" else "";
+  bazelRemoteConfig
+    = condOption "config_file" cfg.yamlConfig
+    + condOption "dir" cfg.dir
+    + condOption "max_size" cfg.maxSize
+    + condOption "host" cfg.bind
+    + condOption "port" cfg.port
+    + condOption "htpasswd_file" cfg.htpasswdFile
+    + condOption "tls_cert_file" cfg.tlsCertFile
+    + condOption "tls_key_file" cfg.tlsKeyFile
+    + condOption "idle_timeout" cfg.idleTimeout
+    ;
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.bazelRemote = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable the Bazel Remote server.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.bazel-remote;
+        defaultText = "pkgs.bazelRemote";
+        description = "Which Bazel Remote derivation to use.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "bazel";
+        description = "User account under which Bazel Remote runs.";
+      };
+
+      pidFile = mkOption {
+        type = types.path;
+        default = "/var/lib/bazelRemote/bazelRemote.pid";
+        description = "";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 8080;
+        description = "The port for Bazel Remote to listen to.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to open ports in the firewall for the server.
+        '';
+      };
+
+      bind = mkOption {
+        type = with types; nullOr str;
+        default = null; # 127.0.0.1
+        description = "The IP interface to bind to.";
+        example = "127.0.0.1";
+      };
+
+      yamlConfig = mkOption {
+        type = with types; nullOr lines;
+        default = null;
+        description = "Path to a YAML configuration file. If this option is specified then all other bazel-remote options are ignored";
+      };
+
+      dir = mkOption {
+        type = types.path;
+        description = "Directory path where to store the cache contents";
+      };
+
+      maxSize = mkOption {
+        type = types.int;
+        description = "The maximum size of the remote cache in GiB";
+      };
+
+      htpasswdFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = "Path to a .htpasswd file. This flag is optional. Please read https://httpd.apache.org/docs/2.4/programs/htpasswd.html";
+      };
+
+      tlsCertFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = "Path to a pem encoded certificate file";
+      };
+
+      tlsKeyFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = "Path to a pem encoded certificate file";
+      };
+
+      idleTimeout = mkOption {
+        type = types.int;
+        default = 0;
+        description = "The maximum period in seconds of having received no request after which the server will shut itself down. Disabled by default";
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.bazelRemote.enable {
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    users.users.bazel =
+      { name = cfg.user;
+        description = "Bazel user";
+      };
+
+    systemd.services.bazel-remote =
+      { description = "Bazel Remote Cache";
+
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+
+        serviceConfig = {
+          ExecStart = "${cfg.package}/bin/bazel-remote ${bazelRemoteConfig}";
+          User = cfg.user;
+        };
+      };
+
+  };
+
+}
diff --git a/pkgs/servers/bazel-remote/default.nix b/pkgs/servers/bazel-remote/default.nix
new file mode 100644
index 000000000000..8bf49d4880d2
--- /dev/null
+++ b/pkgs/servers/bazel-remote/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, buildGoPackage, cacert, git, go }:
+
+buildGoPackage {
+  name = "bazel-remote";
+
+  src = fetchFromGitHub {
+    owner = "buchgr";
+    repo = "bazel-remote";
+    rev = "57a18163783d3d0cb199ad93bcc788c864ec4140";
+    sha256 = "18s977715sc44sgnf0rn48jmi5d7saijnh7xfx7mg5r70llvppk6";
+  };
+
+  goPackagePath = "github.com/buchgr/bazel-remote";
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/buchgr/bazel-remote;
+    description = "A remote HTTP/1.1 cache for Bazel https://bazel.build";
+    license = licenses.asl20;
+    maintainers = [ maintainers.shmish111 ];
+    platforms = platforms.all;
+  };
+
+  goDeps = ./deps.nix;
+
+}
diff --git a/pkgs/servers/bazel-remote/deps.nix b/pkgs/servers/bazel-remote/deps.nix
new file mode 100644
index 000000000000..015990164817
--- /dev/null
+++ b/pkgs/servers/bazel-remote/deps.nix
@@ -0,0 +1,75 @@
+# This file was generated by https://github.com/kamilchm/go2nix v1.2.1
+[
+  {
+    goPackagePath = "cloud.google.com/go";
+    fetch = {
+      type = "git";
+      url = "https://code.googlesource.com/gocloud";
+      rev = "b2f67320b4ef8ea4a3b762e54394254d11fa2844";
+      sha256 = "18ik0azw1jj31svg7ar5616crwhdgjfc1nahsr80gkszmy0yf17w";
+    };
+  }
+  {
+    goPackagePath = "github.com/abbot/go-http-auth";
+    fetch = {
+      type = "git";
+      url = "https://github.com/abbot/go-http-auth";
+      rev = "860ed7f246ff5abfdbd5c7ce618fd37b49fd3d86";
+      sha256 = "1jwa7rh331fpapcx8132ns28zwcglg61n0yyr60rgkj36bkgh08q";
+    };
+  }
+  {
+    goPackagePath = "github.com/djherbis/atime";
+    fetch = {
+      type = "git";
+      url = "https://github.com/djherbis/atime";
+      rev = "2d569978378562c466df74eda2d82900f435c5f4";
+      sha256 = "0szzyv4why235ma6hm4qi5kk2nixyz7sy2pi1m65pw3w77g5xd7i";
+    };
+  }
+  {
+    goPackagePath = "github.com/urfave/cli";
+    fetch = {
+      type = "git";
+      url = "https://github.com/urfave/cli";
+      rev = "b67dcf995b6a7b7f14fad5fcb7cc5441b05e814b";
+      sha256 = "0n5vq4nydlhb7w12jiwphvxqdy4jwpxc3zwlxyhf05lq1nxfb56h";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/crypto";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/crypto";
+      rev = "b01c7a72566457eb1420261cdafef86638fc3861";
+      sha256 = "0snjjwlzsiakzs43pr4gv5wih5xgh9s2kwaq7gq208330fvqnpfk";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "d26f9f9a57f3fab6a695bec0d84433c2c50f8bbf";
+      sha256 = "0yr4y5laqxprfd0lq93c9c64i6h6hvwfg1cyx837h8b85088c51v";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/oauth2";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/oauth2";
+      rev = "99b60b757ec124ebb7d6b7e97f153b19c10ce163";
+      sha256 = "119py9nia7957kf51gg9qvh34d18jb1a293zwfgvdf5inl1ja6y6";
+    };
+  }
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "51d6538a90f86fe93ac480b35f37b2be17fef232";
+      sha256 = "01wj12jzsdqlnidpyjssmj0r4yavlqy7dwrg7adqd8dicjc4ncsa";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8822197c049..625da4f0b5dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23289,4 +23289,6 @@ in
   newlibCross = callPackage ../development/misc/newlib {
     stdenv = crossLibcStdenv;
   };
+
+  bazel-remote = callPackage ../servers/bazel-remote {};
 }
