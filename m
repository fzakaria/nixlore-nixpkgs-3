From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vagrant_libvirt: init at 1.9.5
Date: Mon, 29 May 2017 07:42:51 +0000
Message-ID: <26202.patch.5b73b2e58db7@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202/commits/5b73b2e58db7e1f8a86f56f1ea8d36667f69bc64
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/bundler-env/default.nix      |   2 +
 .../development/tools/vagrant_libvirt/Gemfile |   4 +
 .../tools/vagrant_libvirt/Gemfile.lock        |  41 +++++++
 .../tools/vagrant_libvirt/default.nix         |  46 ++++++++
 .../tools/vagrant_libvirt/gemset.nix          | 106 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   6 +-
 6 files changed, 203 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/vagrant_libvirt/Gemfile
 create mode 100644 pkgs/development/tools/vagrant_libvirt/Gemfile.lock
 create mode 100644 pkgs/development/tools/vagrant_libvirt/default.nix
 create mode 100644 pkgs/development/tools/vagrant_libvirt/gemset.nix

diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index 57ca23d41436..accb1a934500 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -10,6 +10,7 @@
 , pname ? null
 , gemdir ? null
 , gemfile ? null
+, gemflags ? null
 , lockfile ? null
 , gemset ? null
 , ruby ? defs.ruby
@@ -72,6 +73,7 @@ let
       inherit ruby;
       gemName = name;
       gemPath = map (gemName: gems."${gemName}") (attrs.dependencies or []);
+      buildFlags = gemflags;
     }));
 
   # We have to normalize the Gemfile.lock, otherwise bundler tries to be
diff --git a/pkgs/development/tools/vagrant_libvirt/Gemfile b/pkgs/development/tools/vagrant_libvirt/Gemfile
new file mode 100644
index 000000000000..8a57bab497da
--- /dev/null
+++ b/pkgs/development/tools/vagrant_libvirt/Gemfile
@@ -0,0 +1,4 @@
+source 'https://rubygems.org'
+
+gem 'vagrant-libvirt'
+#gem 'vagrant'
diff --git a/pkgs/development/tools/vagrant_libvirt/Gemfile.lock b/pkgs/development/tools/vagrant_libvirt/Gemfile.lock
new file mode 100644
index 000000000000..1083eaa28ef8
--- /dev/null
+++ b/pkgs/development/tools/vagrant_libvirt/Gemfile.lock
@@ -0,0 +1,41 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    builder (3.2.3)
+    excon (0.55.0)
+    fog-core (1.43.0)
+      builder
+      excon (~> 0.49)
+      formatador (~> 0.2)
+    fog-json (1.0.2)
+      fog-core (~> 1.0)
+      multi_json (~> 1.10)
+    fog-libvirt (0.4.0)
+      fog-core (~> 1.27, >= 1.27.4)
+      fog-json
+      fog-xml (~> 0.1.1)
+      json
+      ruby-libvirt (>= 0.7.0)
+    fog-xml (0.1.3)
+      fog-core
+      nokogiri (>= 1.5.11, < 2.0.0)
+    formatador (0.2.5)
+    json (2.1.0)
+    mini_portile2 (2.1.0)
+    multi_json (1.12.1)
+    nokogiri (1.6.8.1)
+      mini_portile2 (~> 2.1.0)
+    ruby-libvirt (0.7.0)
+    vagrant-libvirt (0.0.40)
+      fog-core (~> 1.43.0)
+      fog-libvirt (>= 0.3.0)
+      nokogiri (~> 1.6.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  vagrant-libvirt
+
+BUNDLED WITH
+   1.15.0
diff --git a/pkgs/development/tools/vagrant_libvirt/default.nix b/pkgs/development/tools/vagrant_libvirt/default.nix
new file mode 100644
index 000000000000..e5f1d4d93a7b
--- /dev/null
+++ b/pkgs/development/tools/vagrant_libvirt/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, fetchpatch, git, dpkg, curl, libarchive, openssl, ruby, buildRubyGem, libiconv
+, libxml2, libxslt, pkgconfig, makeWrapper, p7zip, xar, gzip, cpio, bundix, bundler, bundlerEnv, libvirt }:
+
+stdenv.mkDerivation rec {
+  name = "vagrant-${version}";
+  version = "1.9.5";
+  src = fetchurl {
+    url = "https://github.com/mitchellh/vagrant/archive/v${version}.tar.gz";
+    sha256 = "0ancxh93ziyjak1wvjnbg2x7jv1brgbd4pxyi51zkdj867g8xsv9";
+  };
+
+  buildInputs = [ makeWrapper bundler libvirt pkgconfig bundix git ]
+    ++ stdenv.lib.optional stdenv.isDarwin [ p7zip xar gzip cpio ];
+
+  #env = "test";
+  env = bundlerEnv {
+    inherit name;
+    inherit ruby;
+    gemfile = ./Gemfile;
+    lockfile = ./Gemfile.lock;
+    gemset = ./gemset.nix;
+    gemflags = "--with-libvirt-include=${libvirt}/include --with-libvirt-lib=${libvirt}/lib";
+  };
+
+  #phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/bin;
+
+    makeWrapper ${env}/bin/vagrant $out/bin/vagrant --run "extraFlagsArray+=(); extraFlagsArray+=('--with-libvirt-lib=${libvirt}/lib'); extraFlagsArray+=('--with-libvirt-include=${libvirt}/include');
+
+    # install vagrant
+    export HOME=$out
+    export GEM_HOME=$out
+    bundle install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A tool for building complete development environments";
+    homepage    = http://vagrantup.com;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ lovek323 globin jgeerds kamilchm eleanor ];
+    platforms   = with platforms; linux ++ darwin;
+  };
+
+}
diff --git a/pkgs/development/tools/vagrant_libvirt/gemset.nix b/pkgs/development/tools/vagrant_libvirt/gemset.nix
new file mode 100644
index 000000000000..be5affe3eeb2
--- /dev/null
+++ b/pkgs/development/tools/vagrant_libvirt/gemset.nix
@@ -0,0 +1,106 @@
+{
+  builder = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0qibi5s67lpdv1wgcj66wcymcr04q6j4mzws6a479n0mlrmh5wr1";
+      type = "gem";
+    };
+    version = "3.2.3";
+  };
+  excon = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "149grwcry52hi3f1xkbbx74jw5m3qcmiib13wxrk3rw5rz200kmx";
+      type = "gem";
+    };
+    version = "0.55.0";
+  };
+  fog-core = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ac25s2wv7m6av7h7vjzd2bg3srhnn5yrz3lq1xpimhnfmp82sw6";
+      type = "gem";
+    };
+    version = "1.43.0";
+  };
+  fog-json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0advkkdjajkym77r3c0bg2rlahl2akj0vl4p5r273k2qmi16n00r";
+      type = "gem";
+    };
+    version = "1.0.2";
+  };
+  fog-libvirt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1b138i28m5icd3yibf1xlj6mxjfl24z6w4lsqksvb1ap7d1nbqgh";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  fog-xml = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "043lwdw2wsi6d55ifk0w3izi5l1d1h0alwyr3fixic7b94kc812n";
+      type = "gem";
+    };
+    version = "0.1.3";
+  };
+  formatador = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gc26phrwlmlqrmz4bagq1wd5b7g64avpx0ghxr9xdxcvmlii0l0";
+      type = "gem";
+    };
+    version = "0.2.5";
+  };
+  json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01v6jjpvh3gnq6sgllpfqahlgxzj50ailwhj9b3cd20hi2dx0vxp";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  mini_portile2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1y25adxb1hgg1wb2rn20g3vl07qziq6fz364jc5694611zz863hb";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  multi_json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wpc23ls6v2xbk3l1qncsbz16npvmw8p0b38l8czdzri18mp51xk";
+      type = "gem";
+    };
+    version = "1.12.1";
+  };
+  nokogiri = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "045xdg0w7nnsr2f2gb7v7bgx53xbc9dxf0jwzmh2pr3jyrzlm0cj";
+      type = "gem";
+    };
+    version = "1.6.8.1";
+  };
+  ruby-libvirt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00y71gdjk30x40j14g8lq7lmfq30x3f6jyia8m1fl66x00ajdwb1";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
+  vagrant-libvirt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "03vvzckc7wbgb5zp8h9yxcp7s8kzy17nf417m6229f0hl5xdgw80";
+      type = "gem";
+    };
+    version = "0.0.40";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa2d2db948f..c55a9d10f13e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7138,6 +7138,8 @@ with pkgs;
     ruby = ruby_2_2;
   };
 
+  vagrant_libvirt = callPackage ../development/tools/vagrant_libvirt { };
+
   bashdb = callPackage ../development/tools/misc/bashdb { };
 
   gdb = callPackage ../development/tools/misc/gdb {
@@ -13355,7 +13357,7 @@ with pkgs;
   clipit = callPackage ../applications/misc/clipit { };
 
   cloud-print-connector = callPackage ../servers/cloud-print-connector { };
-  
+
   cmatrix = callPackage ../applications/misc/cmatrix { };
 
   cmus = callPackage ../applications/audio/cmus {
@@ -17791,7 +17793,7 @@ with pkgs;
   coqPackages_8_5 = mkCoqPackages_8_5 coqPackages_8_5;
   coqPackages_8_6 = mkCoqPackages_8_6 coqPackages_8_6;
   coqPackages = coqPackages_8_6;
-  
+
   coq_8_4 = coqPackages_8_4.coq;
   coq_8_5 = coqPackages_8_5.coq;
   coq_8_6 = coqPackages_8_6.coq;
