From: =?utf-8?q?Ga=C3=ABtan_Andr=C3=A9?= <g.andre@adveez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add chefdk tools to chefdk package
Date: Tue, 19 Jan 2016 21:11:12 +0000
Message-ID: <12484.patch.ecb555b84a73@nixpkgs.nixlore.dev>
In-Reply-To: <12484@nixpkgs.nixlore.dev>
References: <12484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12484/commits/ecb555b84a73054f5bf9e303217104bf57bcadb1
X-GitHub-Login: rvlander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gecode/3.7.3.nix |  21 +
 pkgs/development/tools/chefdk/Gemfile       |   5 +-
 pkgs/development/tools/chefdk/Gemfile.lock  | 175 ++++----
 pkgs/development/tools/chefdk/default.nix   |   6 +-
 pkgs/development/tools/chefdk/gemset.nix    | 416 +++++++++++++-------
 pkgs/top-level/all-packages.nix             |   2 +
 6 files changed, 403 insertions(+), 222 deletions(-)
 create mode 100644 pkgs/development/libraries/gecode/3.7.3.nix

diff --git a/pkgs/development/libraries/gecode/3.7.3.nix b/pkgs/development/libraries/gecode/3.7.3.nix
new file mode 100644
index 000000000000..28809360aaae
--- /dev/null
+++ b/pkgs/development/libraries/gecode/3.7.3.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, perl }:
+
+stdenv.mkDerivation rec {
+  name = "gecode-${version}";
+  version = "3.7.3";
+
+  src = fetchurl {
+    url = "http://www.gecode.org/download/${name}.tar.gz";
+    sha256 = "e7cc8bcc18b49195fef0544061bdd2e484a1240923e4e85fa39e8d6bb492854c";
+  };
+
+  buildInputs = [ perl ];
+
+  meta = with stdenv.lib; {
+    license = licenses.mit;
+    homepage = http://www.gecode.org;
+    description = "Toolkit for developing constraint-based systems";
+    platforms = platforms.all;
+    maintainers = [ maintainers.manveru ];
+  };
+}
diff --git a/pkgs/development/tools/chefdk/Gemfile b/pkgs/development/tools/chefdk/Gemfile
index 9cd40fd3f4b6..273b35f659ee 100644
--- a/pkgs/development/tools/chefdk/Gemfile
+++ b/pkgs/development/tools/chefdk/Gemfile
@@ -1,3 +1,6 @@
 source "https://rubygems.org"
 
-gem 'chef-dk'
+gem 'chef'
+gem 'berkshelf'
+gem 'knife-solo'
+gem 'knife-solo_data_bag'
diff --git a/pkgs/development/tools/chefdk/Gemfile.lock b/pkgs/development/tools/chefdk/Gemfile.lock
index 28b0e7f8aa43..db26d8c8c0d4 100644
--- a/pkgs/development/tools/chefdk/Gemfile.lock
+++ b/pkgs/development/tools/chefdk/Gemfile.lock
@@ -1,9 +1,43 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    addressable (2.3.8)
+    berkshelf (4.0.1)
+      addressable (~> 2.3.4)
+      berkshelf-api-client (~> 2.0)
+      buff-config (~> 1.0)
+      buff-extensions (~> 1.0)
+      buff-shell_out (~> 0.1)
+      celluloid (= 0.16.0)
+      celluloid-io (~> 0.16.1)
+      cleanroom (~> 1.0)
+      faraday (~> 0.9.0)
+      httpclient (~> 2.6.0)
+      minitar (~> 0.5.4)
+      octokit (~> 3.0)
+      retryable (~> 2.0)
+      ridley (~> 4.3)
+      solve (~> 1.1)
+      thor (~> 0.19)
+    berkshelf-api-client (2.0.0)
+      faraday (~> 0.9.1)
+      httpclient (~> 2.6.0)
+    buff-config (1.0.1)
+      buff-extensions (~> 1.0)
+      varia_model (~> 0.4)
+    buff-extensions (1.0.0)
+    buff-ignore (1.1.1)
+    buff-ruby_engine (0.1.0)
+    buff-shell_out (0.2.0)
+      buff-ruby_engine (~> 0.1.0)
     builder (3.2.2)
-    chef (12.5.1)
-      chef-config (= 12.5.1)
+    celluloid (0.16.0)
+      timers (~> 4.0.0)
+    celluloid-io (0.16.2)
+      celluloid (>= 0.16.0)
+      nio4r (>= 1.1.0)
+    chef (12.6.0)
+      chef-config (= 12.6.0)
       chef-zero (~> 4.2, >= 4.2.2)
       diff-lcs (~> 1.2, >= 1.2.4)
       erubis (~> 2.7)
@@ -17,78 +51,59 @@ GEM
       net-ssh-multi (~> 1.1)
       ohai (>= 8.6.0.alpha.1, < 9)
       plist (~> 3.1.0)
+      proxifier (~> 1.0)
       pry (~> 0.9)
-      rspec-core (~> 3.2)
-      rspec-expectations (~> 3.2)
-      rspec-mocks (~> 3.2)
+      rspec-core (~> 3.4)
+      rspec-expectations (~> 3.4)
+      rspec-mocks (~> 3.4)
       rspec_junit_formatter (~> 0.2.0)
       serverspec (~> 2.7)
       specinfra (~> 2.10)
       syslog-logger (~> 1.6)
-    chef-config (12.5.1)
+    chef-config (12.6.0)
       mixlib-config (~> 2.0)
       mixlib-shellout (~> 2.0)
-    chef-dk (0.10.0)
-      chef (~> 12.0, >= 12.2.1)
-      chef-provisioning (~> 1.2)
-      cookbook-omnifetch (~> 0.2, >= 0.2.2)
-      diff-lcs (~> 1.0)
-      ffi-yajl (>= 1.0, < 3.0)
-      minitar (~> 0.5.4)
-      mixlib-cli (~> 1.5)
-      mixlib-shellout (~> 2.0)
-      paint (~> 1.0)
-      solve (~> 2.0, >= 2.0.1)
-    chef-provisioning (1.5.0)
-      cheffish (~> 1.3, >= 1.3.1)
-      inifile (~> 2.0)
-      mixlib-install (~> 0.7.0)
-      net-scp (~> 1.0)
-      net-ssh (~> 2.0)
-      net-ssh-gateway (~> 1.2.0)
-      winrm (~> 1.3)
-    chef-zero (4.3.2)
+    chef-zero (4.4.0)
       ffi-yajl (~> 2.2)
       hashie (>= 2.0, < 4.0)
       mixlib-log (~> 1.3)
       rack
       uuidtools (~> 2.1)
-    cheffish (1.6.0)
-      chef-zero (~> 4.3)
+    cleanroom (1.0.0)
     coderay (1.1.0)
-    cookbook-omnifetch (0.2.2)
-      minitar (~> 0.5.4)
+    dep-selector-libgecode (1.0.2)
+    dep_selector (1.0.3)
+      dep-selector-libgecode (~> 1.0)
+      ffi (~> 1.9)
     diff-lcs (1.2.5)
     erubis (2.7.0)
+    faraday (0.9.2)
+      multipart-post (>= 1.2, < 3)
     ffi (1.9.10)
-    ffi-yajl (2.2.2)
+    ffi-yajl (2.2.3)
       libyajl2 (~> 1.2)
-    gssapi (1.2.0)
-      ffi (>= 1.0.1)
-    gyoku (1.3.1)
-      builder (>= 2.1.2)
     hashie (3.4.3)
     highline (1.7.8)
-    httpclient (2.7.0.1)
-    inifile (2.0.2)
-    ipaddress (0.8.0)
+    hitimes (1.2.3)
+    httpclient (2.6.0.1)
+    ipaddress (0.8.2)
+    json (1.8.3)
+    knife-solo (0.5.1)
+      chef (>= 10.20)
+      erubis (~> 2.7.0)
+      net-ssh (~> 2.7, < 3.0)
+    knife-solo_data_bag (1.1.0)
     libyajl2 (1.2.0)
-    little-plugger (1.1.4)
-    logging (2.0.0)
-      little-plugger (~> 1.1)
-      multi_json (~> 1.10)
     method_source (0.8.2)
-    mime-types (2.99)
     minitar (0.5.4)
     mixlib-authentication (1.3.0)
       mixlib-log
     mixlib-cli (1.5.0)
     mixlib-config (2.2.1)
-    mixlib-install (0.7.0)
     mixlib-log (1.6.0)
     mixlib-shellout (2.2.5)
-    molinillo (0.2.3)
     multi_json (1.11.2)
+    multipart-post (2.0.0)
     net-scp (1.2.1)
       net-ssh (>= 2.6.5)
     net-ssh (2.9.2)
@@ -98,13 +113,14 @@ GEM
       net-ssh (>= 2.6.5)
       net-ssh-gateway (>= 1.2.0)
     net-telnet (0.1.1)
-    nori (2.6.0)
-    ohai (8.7.0)
+    nio4r (1.2.0)
+    octokit (3.8.0)
+      sawyer (~> 0.6.0, >= 0.5.3)
+    ohai (8.8.1)
       chef-config (>= 12.5.0.alpha.1, < 13)
       ffi (~> 1.9)
       ffi-yajl (~> 2.2)
       ipaddress
-      mime-types (~> 2.0)
       mixlib-cli
       mixlib-config (~> 2.0)
       mixlib-log
@@ -112,14 +128,33 @@ GEM
       rake (~> 10.1)
       systemu (~> 2.6.4)
       wmi-lite (~> 1.0)
-    paint (1.0.0)
     plist (3.1.0)
+    proxifier (1.0.3)
     pry (0.10.3)
       coderay (~> 1.1.0)
       method_source (~> 0.8.1)
       slop (~> 3.4)
     rack (1.6.4)
-    rake (10.4.2)
+    rake (10.5.0)
+    retryable (2.0.3)
+    ridley (4.4.2)
+      addressable
+      buff-config (~> 1.0)
+      buff-extensions (~> 1.0)
+      buff-ignore (~> 1.1)
+      buff-shell_out (~> 0.1)
+      celluloid (~> 0.16.0)
+      celluloid-io (~> 0.16.1)
+      chef-config
+      erubis
+      faraday (~> 0.9.0)
+      hashie (>= 2.0.2, < 4.0.0)
+      httpclient (~> 2.6)
+      json (>= 1.7.7)
+      mixlib-authentication (>= 1.3.0)
+      retryable (~> 2.0)
+      semverse (~> 1.1)
+      varia_model (~> 0.4.0)
     rspec (3.4.0)
       rspec-core (~> 3.4.0)
       rspec-expectations (~> 3.4.0)
@@ -132,49 +167,51 @@ GEM
     rspec-its (1.2.0)
       rspec-core (>= 3.0.0)
       rspec-expectations (>= 3.0.0)
-    rspec-mocks (3.4.0)
+    rspec-mocks (3.4.1)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.4.0)
     rspec-support (3.4.1)
     rspec_junit_formatter (0.2.3)
       builder (< 4)
       rspec-core (>= 2, < 4, != 2.12.0)
-    rubyntlm (0.4.0)
+    sawyer (0.6.0)
+      addressable (~> 2.3.5)
+      faraday (~> 0.8, < 0.10)
     semverse (1.2.1)
-    serverspec (2.24.3)
+    serverspec (2.29.0)
       multi_json
       rspec (~> 3.0)
       rspec-its
-      specinfra (~> 2.43)
+      specinfra (~> 2.48)
     sfl (2.2)
     slop (3.6.0)
-    solve (2.0.1)
-      molinillo (~> 0.2.3)
+    solve (1.2.1)
+      dep_selector (~> 1.0)
       semverse (~> 1.1)
-    specinfra (2.44.5)
+    specinfra (2.49.0)
       net-scp
-      net-ssh (~> 2.7)
+      net-ssh (>= 2.7, < 3.1)
       net-telnet
       sfl
     syslog-logger (1.6.8)
     systemu (2.6.5)
+    thor (0.19.1)
+    timers (4.0.4)
+      hitimes
     uuidtools (2.1.5)
-    winrm (1.3.6)
-      builder (>= 2.1.2)
-      gssapi (~> 1.2)
-      gyoku (~> 1.0)
-      httpclient (~> 2.2, >= 2.2.0.2)
-      logging (>= 1.6.1, < 3.0)
-      nori (~> 2.0)
-      rubyntlm (~> 0.4.0)
-      uuidtools (~> 2.1.2)
+    varia_model (0.4.1)
+      buff-extensions (~> 1.0)
+      hashie (>= 2.0.2, < 4.0.0)
     wmi-lite (1.0.0)
 
 PLATFORMS
   ruby
 
 DEPENDENCIES
-  chef-dk
+  berkshelf
+  chef
+  knife-solo
+  knife-solo_data_bag
 
 BUNDLED WITH
-   1.10.5
+   1.10.6
diff --git a/pkgs/development/tools/chefdk/default.nix b/pkgs/development/tools/chefdk/default.nix
index 3b427aae4d25..084c0f9e908e 100644
--- a/pkgs/development/tools/chefdk/default.nix
+++ b/pkgs/development/tools/chefdk/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, bundlerEnv, ruby, perl, autoconf }:
+{ stdenv, lib, bundlerEnv, ruby, perl, autoconf, gecode_3_7_3}:
 
 bundlerEnv {
   name = "chefdk-0.10.0";
@@ -8,13 +8,13 @@ bundlerEnv {
   lockfile = ./Gemfile.lock;
   gemset = ./gemset.nix;
 
-  buildInputs = [ perl autoconf ];
+  buildInputs = [ perl autoconf gecode_3_7_3 ];
 
   meta = with lib; {
     description = "A streamlined development and deployment workflow for Chef platform";
     homepage    = https://downloads.chef.io/chef-dk/;
     license     = licenses.asl20;
-    maintainers = with maintainers; [ offline ];
+    maintainers = with maintainers; [ offline rvlander ];
     platforms   = platforms.unix;
   };
 }
diff --git a/pkgs/development/tools/chefdk/gemset.nix b/pkgs/development/tools/chefdk/gemset.nix
index cb4c1fcb67d6..4633c701f497 100644
--- a/pkgs/development/tools/chefdk/gemset.nix
+++ b/pkgs/development/tools/chefdk/gemset.nix
@@ -1,4 +1,89 @@
 {
+  "addressable" = {
+    version = "2.3.8";
+    source = {
+      type = "gem";
+      sha256 = "1533axm85gpz267km9gnfarf9c78g2scrysd6b8yw33vmhkz2km6";
+    };
+  };
+  "berkshelf" = {
+    version = "4.0.1";
+    source = {
+      type = "gem";
+      sha256 = "14mh88lzpmlsc2q2m611pd3vyvxnhi16klnnrbg5ccrdl7xn4l4a";
+    };
+    dependencies = [
+      "addressable"
+      "berkshelf-api-client"
+      "buff-config"
+      "buff-extensions"
+      "buff-shell_out"
+      "celluloid"
+      "celluloid-io"
+      "cleanroom"
+      "faraday"
+      "httpclient"
+      "minitar"
+      "octokit"
+      "retryable"
+      "ridley"
+      "solve"
+      "thor"
+    ];
+  };
+  "berkshelf-api-client" = {
+    version = "2.0.0";
+    source = {
+      type = "gem";
+      sha256 = "18kmbmilkj7dgykli8z22kdx5hvpxwvsby7xjlsj23gi1akk6lyl";
+    };
+    dependencies = [
+      "faraday"
+      "httpclient"
+    ];
+  };
+  "buff-config" = {
+    version = "1.0.1";
+    source = {
+      type = "gem";
+      sha256 = "0r3h3mk1dj7pc4zymz450bdqp23faqprx363ji4zfdg8z6r31jfh";
+    };
+    dependencies = [
+      "buff-extensions"
+      "varia_model"
+    ];
+  };
+  "buff-extensions" = {
+    version = "1.0.0";
+    source = {
+      type = "gem";
+      sha256 = "1jqb5sn38qgx66lc4km6rljzz05myijjw12hznz1fk0k4qfw6yzk";
+    };
+  };
+  "buff-ignore" = {
+    version = "1.1.1";
+    source = {
+      type = "gem";
+      sha256 = "1ghzhkgbq7f5fc7xilw0c9gspxpdhqhq3ygi1ybjm6r0dxlmvdb4";
+    };
+  };
+  "buff-ruby_engine" = {
+    version = "0.1.0";
+    source = {
+      type = "gem";
+      sha256 = "1llpwpmzkakbgz9fc3vr1298cx1n9zv1g25fwj80xnnr7428aj8p";
+    };
+  };
+  "buff-shell_out" = {
+    version = "0.2.0";
+    source = {
+      type = "gem";
+      sha256 = "0sphb69vxm346ys2laiz174k5jx628vfwz9ch8g2w9plc4xkxf3p";
+    };
+    dependencies = [
+      "buff-ruby_engine"
+    ];
+  };
   "builder" = {
     version = "3.2.2";
     source = {
@@ -6,11 +91,32 @@
       sha256 = "14fii7ab8qszrvsvhz6z2z3i4dw0h41a62fjr2h1j8m41vbrmyv2";
     };
   };
+  "celluloid" = {
+    version = "0.16.0";
+    source = {
+      type = "gem";
+      sha256 = "044xk0y7i1xjafzv7blzj5r56s7zr8nzb619arkrl390mf19jxv3";
+    };
+    dependencies = [
+      "timers"
+    ];
+  };
+  "celluloid-io" = {
+    version = "0.16.2";
+    source = {
+      type = "gem";
+      sha256 = "1l1x0p6daa5vskywrvaxdlanwib3k5pps16axwyy4p8d49pn9rnx";
+    };
+    dependencies = [
+      "celluloid"
+      "nio4r"
+    ];
+  };
   "chef" = {
-    version = "12.5.1";
+    version = "12.6.0";
     source = {
       type = "gem";
-      sha256 = "0hf6766wmh1dg7f09hi80s8hn1knvzgnaimbhvc05b4q973k5lmb";
+      sha256 = "0zg1462lrnz8xbvqyj7skjyikdn73hd1ccmnkx9jzj5gg4rfkf25";
     };
     dependencies = [
       "chef-config"
@@ -27,6 +133,7 @@
       "net-ssh-multi"
       "ohai"
       "plist"
+      "proxifier"
       "pry"
       "rspec-core"
       "rspec-expectations"
@@ -38,56 +145,21 @@
     ];
   };
   "chef-config" = {
-    version = "12.5.1";
+    version = "12.6.0";
     source = {
       type = "gem";
-      sha256 = "18iqlf9x3iavh6183zlkiasxsz45drshihmk8yj56prrzfiys67m";
+      sha256 = "0clbamqxi8dy69a9bhi3aswl42lpfah3w2kjy6a81953jkyjjwwm";
     };
     dependencies = [
       "mixlib-config"
       "mixlib-shellout"
     ];
   };
-  "chef-dk" = {
-    version = "0.10.0";
-    source = {
-      type = "gem";
-      sha256 = "0gxm8dbq7y4bf9wb8zad9q5idsl88f1nm3rvnd2am0xka6bnxv29";
-    };
-    dependencies = [
-      "chef"
-      "chef-provisioning"
-      "cookbook-omnifetch"
-      "diff-lcs"
-      "ffi-yajl"
-      "minitar"
-      "mixlib-cli"
-      "mixlib-shellout"
-      "paint"
-      "solve"
-    ];
-  };
-  "chef-provisioning" = {
-    version = "1.5.0";
-    source = {
-      type = "gem";
-      sha256 = "1xln9hf8mcm81cmw96ccmyzrak54fbjrl9wgii37rx04v4a2435n";
-    };
-    dependencies = [
-      "cheffish"
-      "inifile"
-      "mixlib-install"
-      "net-scp"
-      "net-ssh"
-      "net-ssh-gateway"
-      "winrm"
-    ];
-  };
   "chef-zero" = {
-    version = "4.3.2";
+    version = "4.4.0";
     source = {
       type = "gem";
-      sha256 = "1djnxs97kj13vj1hxx4v6978pkwm8i03p76gbirbp3z2zs6jyvjf";
+      sha256 = "1a8kky15wjj1v2lbjpilija4lbqslsymvbmg4w21ch7p0k66fkyc";
     };
     dependencies = [
       "ffi-yajl"
@@ -97,15 +169,12 @@
       "uuidtools"
     ];
   };
-  "cheffish" = {
-    version = "1.6.0";
+  "cleanroom" = {
+    version = "1.0.0";
     source = {
       type = "gem";
-      sha256 = "10aj660azybnf7444a604pjs8p9pvwm3n4mavy8mp3g30yr07paq";
+      sha256 = "1r6qa4b248jasv34vh7rw91pm61gzf8g5dvwx2gxrshjs7vbhfml";
     };
-    dependencies = [
-      "chef-zero"
-    ];
   };
   "coderay" = {
     version = "1.1.0";
@@ -114,14 +183,22 @@
       sha256 = "059wkzlap2jlkhg460pkwc1ay4v4clsmg1bp4vfzjzkgwdckr52s";
     };
   };
-  "cookbook-omnifetch" = {
-    version = "0.2.2";
+  "dep-selector-libgecode" = {
+    version = "1.0.2";
+    source = {
+      type = "gem";
+      sha256 = "0755ps446wc4cf26ggmvibr4wmap6ch7zhkh1qmx1p6lic2hr4gn";
+    };
+  };
+  "dep_selector" = {
+    version = "1.0.3";
     source = {
       type = "gem";
-      sha256 = "1ml25xc69nsgbvp9a6w9yi376rav7b659cvyr8qhfb4jaj4l1yd6";
+      sha256 = "1ic90j3d6hmyxmdxzdz8crwmvw61f4kj0jphk43m6ipcx6bkphzw";
     };
     dependencies = [
-      "minitar"
+      "dep-selector-libgecode"
+      "ffi"
     ];
   };
   "diff-lcs" = {
@@ -138,41 +215,31 @@
       sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
     };
   };
-  "ffi" = {
-    version = "1.9.10";
+  "faraday" = {
+    version = "0.9.2";
     source = {
       type = "gem";
-      sha256 = "1m5mprppw0xcrv2mkim5zsk70v089ajzqiq5hpyb0xg96fcyzyxj";
-    };
-  };
-  "ffi-yajl" = {
-    version = "2.2.2";
-    source = {
-      type = "gem";
-      sha256 = "013n5cf80p2wfpmj1mdjkbmcyx3hg4c81wl3bamglaf4i12a2qk2";
+      sha256 = "1kplqkpn2s2yl3lxdf6h7sfldqvkbkpxwwxhyk7mdhjplb5faqh6";
     };
     dependencies = [
-      "libyajl2"
+      "multipart-post"
     ];
   };
-  "gssapi" = {
-    version = "1.2.0";
+  "ffi" = {
+    version = "1.9.10";
     source = {
       type = "gem";
-      sha256 = "0j93nsf9j57p7x4aafalvjg8hia2mmqv3aky7fmw2ck5yci343ix";
+      sha256 = "1m5mprppw0xcrv2mkim5zsk70v089ajzqiq5hpyb0xg96fcyzyxj";
     };
-    dependencies = [
-      "ffi"
-    ];
   };
-  "gyoku" = {
-    version = "1.3.1";
+  "ffi-yajl" = {
+    version = "2.2.3";
     source = {
       type = "gem";
-      sha256 = "1wn0sl14396g5lyvp8sjmcb1hw9rbyi89gxng91r7w4df4jwiidh";
+      sha256 = "14wgy2isc5yir4zdkk0l3hzh1s1ycwblqb1hllbv4g9svb9naqbz";
     };
     dependencies = [
-      "builder"
+      "libyajl2"
     ];
   };
   "hashie" = {
@@ -189,64 +256,65 @@
       sha256 = "1nf5lgdn6ni2lpfdn4gk3gi47fmnca2bdirabbjbz1fk9w4p8lkr";
     };
   };
-  "httpclient" = {
-    version = "2.7.0.1";
+  "hitimes" = {
+    version = "1.2.3";
     source = {
       type = "gem";
-      sha256 = "0k6bqsaqq6c824vrbfb5pkz8bpk565zikd10w85rzj2dy809ik6c";
+      sha256 = "1fr9raz7652bnnx09dllyjdlnwdxsnl0ig5hq9s4s8vackvmckv4";
     };
   };
-  "inifile" = {
-    version = "2.0.2";
+  "httpclient" = {
+    version = "2.6.0.1";
     source = {
       type = "gem";
-      sha256 = "03rpacxnrnisjhd2zhc7629ica958bkdbakicl5kipw1wbprck25";
+      sha256 = "0haz4s9xnzr73mkfpgabspj43bhfm9znmpmgdk74n6gih1xlrx1l";
     };
   };
   "ipaddress" = {
-    version = "0.8.0";
+    version = "0.8.2";
     source = {
       type = "gem";
-      sha256 = "0cwy4pyd9nl2y2apazp3hvi12gccj5a3ify8mi8k3knvxi5wk2ir";
+      sha256 = "0sl0ldvhd6j0qbwhz18w24qy65mdj448b2vhgh2cwn7xrkksmv9l";
     };
   };
-  "libyajl2" = {
-    version = "1.2.0";
+  "json" = {
+    version = "1.8.3";
     source = {
       type = "gem";
-      sha256 = "0n5j0p8dxf9xzb9n4bkdr8w0a8gg3jzrn9indri3n0fv90gcs5qi";
+      sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
     };
   };
-  "little-plugger" = {
-    version = "1.1.4";
+  "knife-solo" = {
+    version = "0.5.1";
     source = {
       type = "gem";
-      sha256 = "1frilv82dyxnlg8k1jhrvyd73l6k17mxc5vwxx080r4x1p04gwym";
+      sha256 = "0lcii10xa3i4sccp0nc8nkpisqbxh6cwyfakl1hv3my7zpajg6ia";
     };
+    dependencies = [
+      "chef"
+      "erubis"
+      "net-ssh"
+    ];
   };
-  "logging" = {
-    version = "2.0.0";
+  "knife-solo_data_bag" = {
+    version = "1.1.0";
     source = {
       type = "gem";
-      sha256 = "0ka5q88qvc2w7yr9z338jwxcyj1kifmbr9is5hps2f37asismqvb";
+      sha256 = "1hn4qz3xmzfph04z4prmk1820qshwibxr7ihv96ry47n3bqw5z3k";
     };
-    dependencies = [
-      "little-plugger"
-      "multi_json"
-    ];
   };
-  "method_source" = {
-    version = "0.8.2";
+  "libyajl2" = {
+    version = "1.2.0";
     source = {
       type = "gem";
-      sha256 = "1g5i4w0dmlhzd18dijlqw5gk27bv6dj2kziqzrzb7mpgxgsd1sf2";
+      sha256 = "0n5j0p8dxf9xzb9n4bkdr8w0a8gg3jzrn9indri3n0fv90gcs5qi";
     };
   };
-  "mime-types" = {
-    version = "2.99";
+  "method_source" = {
+    version = "0.8.2";
     source = {
       type = "gem";
-      sha256 = "1hravghdnk9qbibxb3ggzv7mysl97djh8n0rsswy3ssjaw7cbvf2";
+      sha256 = "1g5i4w0dmlhzd18dijlqw5gk27bv6dj2kziqzrzb7mpgxgsd1sf2";
     };
   };
   "minitar" = {
@@ -280,13 +348,6 @@
       sha256 = "0smhnyhw1va94vrd7zapxplbavbs4dc78h9yd1yfv52fzxx16zk3";
     };
   };
-  "mixlib-install" = {
-    version = "0.7.0";
-    source = {
-      type = "gem";
-      sha256 = "0ll1p7v7fp3rf11dz8pifz33jhl4bdg779n4hzlnbia2z7xfsa2w";
-    };
-  };
   "mixlib-log" = {
     version = "1.6.0";
     source = {
@@ -301,18 +362,18 @@
       sha256 = "1is07rar0x8n9h67j4iyrxz2yfgis4bnhh3x7vhbbi6khqqixg79";
     };
   };
-  "molinillo" = {
-    version = "0.2.3";
+  "multi_json" = {
+    version = "1.11.2";
     source = {
       type = "gem";
-      sha256 = "1ylvnpdn20nna488mkzpq3iy6gr866gmkiv090c7g5h88x1qws0b";
+      sha256 = "1rf3l4j3i11lybqzgq2jhszq7fh7gpmafjzd14ymp9cjfxqg596r";
     };
   };
-  "multi_json" = {
-    version = "1.11.2";
+  "multipart-post" = {
+    version = "2.0.0";
     source = {
       type = "gem";
-      sha256 = "1rf3l4j3i11lybqzgq2jhszq7fh7gpmafjzd14ymp9cjfxqg596r";
+      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
     };
   };
   "net-scp" = {
@@ -360,25 +421,34 @@
       sha256 = "13qxznpwmc3hs51b76wqx2w29r158gzzh8719kv2gpi56844c8fx";
     };
   };
-  "nori" = {
-    version = "2.6.0";
+  "nio4r" = {
+    version = "1.2.0";
     source = {
       type = "gem";
-      sha256 = "066wc774a2zp4vrq3k7k8p0fhv30ymqmxma1jj7yg5735zls8agn";
+      sha256 = "1g3cvq16k04277fjg7i8yisp038x4v5s7745qlk96yn02lhm49rl";
     };
   };
+  "octokit" = {
+    version = "3.8.0";
+    source = {
+      type = "gem";
+      sha256 = "0vmknh0vz1g734q32kgpxv0qwz9ifmnw2jfpd2w5rrk6xwq1k7a8";
+    };
+    dependencies = [
+      "sawyer"
+    ];
+  };
   "ohai" = {
-    version = "8.7.0";
+    version = "8.8.1";
     source = {
       type = "gem";
-      sha256 = "1f10kgxh89iwij54yx8q11n1q87653ckvdmdwg8cwz3qlgf4flhy";
+      sha256 = "1kk1z3ksbspbw5yvx2l6nb5ibiwqw67k0rkpqs9smmkbfj213f4j";
     };
     dependencies = [
       "chef-config"
       "ffi"
       "ffi-yajl"
       "ipaddress"
-      "mime-types"
       "mixlib-cli"
       "mixlib-config"
       "mixlib-log"
@@ -388,18 +458,18 @@
       "wmi-lite"
     ];
   };
-  "paint" = {
-    version = "1.0.0";
+  "plist" = {
+    version = "3.1.0";
     source = {
       type = "gem";
-      sha256 = "0mhwj6w60q40w4f6jz8xx8bv1kghjvsjc3d8q8pnslax4fkmzbp1";
+      sha256 = "0rh8nddwdya888j1f4wix3dfan1rlana3mc7mwrvafxir88a1qcs";
     };
   };
-  "plist" = {
-    version = "3.1.0";
+  "proxifier" = {
+    version = "1.0.3";
     source = {
       type = "gem";
-      sha256 = "0rh8nddwdya888j1f4wix3dfan1rlana3mc7mwrvafxir88a1qcs";
+      sha256 = "1abzlg39cfji1nx3i8kmb5k3anr2rd392yg2icms24wkqz9g9zj0";
     };
   };
   "pry" = {
@@ -422,12 +492,45 @@
     };
   };
   "rake" = {
-    version = "10.4.2";
+    version = "10.5.0";
+    source = {
+      type = "gem";
+      sha256 = "0jcabbgnjc788chx31sihc5pgbqnlc1c75wakmqlbjdm8jns2m9b";
+    };
+  };
+  "retryable" = {
+    version = "2.0.3";
     source = {
       type = "gem";
-      sha256 = "1rn03rqlf1iv6n87a78hkda2yqparhhaivfjpizblmxvlw2hk5r8";
+      sha256 = "0lr3wasxwdyzr0bag179003hs2ycn9w86m450pazc81v19j4x1dq";
     };
   };
+  "ridley" = {
+    version = "4.4.2";
+    source = {
+      type = "gem";
+      sha256 = "0avcjwm416rhsjn6hglggbwxpmhh07rsh2mk4j9krhlyym0ccadn";
+    };
+    dependencies = [
+      "addressable"
+      "buff-config"
+      "buff-extensions"
+      "buff-ignore"
+      "buff-shell_out"
+      "celluloid"
+      "celluloid-io"
+      "chef-config"
+      "erubis"
+      "faraday"
+      "hashie"
+      "httpclient"
+      "json"
+      "mixlib-authentication"
+      "retryable"
+      "semverse"
+      "varia_model"
+    ];
+  };
   "rspec" = {
     version = "3.4.0";
     source = {
@@ -473,10 +576,10 @@
     ];
   };
   "rspec-mocks" = {
-    version = "3.4.0";
+    version = "3.4.1";
     source = {
       type = "gem";
-      sha256 = "0iw9qvpawj3cfcg3xipi1v4y11g9q4f5lvmzgksn6f0chf97sjy1";
+      sha256 = "0sk8ijq5d6bwhvjq94gfm02fssxkm99bgpasqazsmmll5m1cn7vr";
     };
     dependencies = [
       "diff-lcs"
@@ -501,12 +604,16 @@
       "rspec-core"
     ];
   };
-  "rubyntlm" = {
-    version = "0.4.0";
+  "sawyer" = {
+    version = "0.6.0";
     source = {
       type = "gem";
-      sha256 = "03xmi8mxcbc5laad10r6b705dk4vyhl9lr7h940f2rhibymxq45x";
+      sha256 = "0fk43bzwn816qj1ksiicm2i1kmzv5675cmnvk57kmfmi4rfsyjpy";
     };
+    dependencies = [
+      "addressable"
+      "faraday"
+    ];
   };
   "semverse" = {
     version = "1.2.1";
@@ -516,10 +623,10 @@
     };
   };
   "serverspec" = {
-    version = "2.24.3";
+    version = "2.29.0";
     source = {
       type = "gem";
-      sha256 = "03v6qqshqjsvbbjf1pwbi2mzgqg84wdbhnqb3gdbl1m9bz7sxg1n";
+      sha256 = "06sp2zbvd2i7gpdsra6xyzxb1fk824slz89xxp9wb3g5czfyd1dz";
     };
     dependencies = [
       "multi_json"
@@ -543,21 +650,21 @@
     };
   };
   "solve" = {
-    version = "2.0.1";
+    version = "1.2.1";
     source = {
       type = "gem";
-      sha256 = "0009xvg40y59bijds5njnwfshfw68wmj54yz3qy538g9rpxvmqp1";
+      sha256 = "0ff5iwhsr6fcp10gd2ivrx1fcw3lm5f5f11srhy2z5dc3v79mcja";
     };
     dependencies = [
-      "molinillo"
+      "dep_selector"
       "semverse"
     ];
   };
   "specinfra" = {
-    version = "2.44.5";
+    version = "2.49.0";
     source = {
       type = "gem";
-      sha256 = "018i3bmmy7lc21hagvwfmz2sdfj0v87a7yy3z162lcpq62vxw89r";
+      sha256 = "0ls9fjsbgkgk4n6z7vhv71nkii5b64bzzisrr2y29s430l56qhx6";
     };
     dependencies = [
       "net-scp"
@@ -580,6 +687,23 @@
       sha256 = "0gmkbakhfci5wnmbfx5i54f25j9zsvbw858yg3jjhfs5n4ad1xq1";
     };
   };
+  "thor" = {
+    version = "0.19.1";
+    source = {
+      type = "gem";
+      sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
+    };
+  };
+  "timers" = {
+    version = "4.0.4";
+    source = {
+      type = "gem";
+      sha256 = "1jx4wb0x182gmbcs90vz0wzfyp8afi1mpl9w5ippfncyk4kffvrz";
+    };
+    dependencies = [
+      "hitimes"
+    ];
+  };
   "uuidtools" = {
     version = "2.1.5";
     source = {
@@ -587,21 +711,15 @@
       sha256 = "0zjvq1jrrnzj69ylmz1xcr30skf9ymmvjmdwbvscncd7zkr8av5g";
     };
   };
-  "winrm" = {
-    version = "1.3.6";
+  "varia_model" = {
+    version = "0.4.1";
     source = {
       type = "gem";
-      sha256 = "1rx42y5w9d3w6axxwdj9zckzsgsjk172zxn52w2jj65spl98vxbc";
+      sha256 = "1qm9fhizfry055yras9g1129lfd48fxg4lh0hck8h8cvjdjz1i62";
     };
     dependencies = [
-      "builder"
-      "gssapi"
-      "gyoku"
-      "httpclient"
-      "logging"
-      "nori"
-      "rubyntlm"
-      "uuidtools"
+      "buff-extensions"
+      "hashie"
     ];
   };
   "wmi-lite" = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac1e29d13f6e..3e5ec32de6ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6440,6 +6440,8 @@ let
 
   gecode = callPackage ../development/libraries/gecode { };
 
+  gecode_3_7_3 = callPackage ../development/libraries/gecode/3.7.3.nix { };
+
   gegl = callPackage ../development/libraries/gegl { };
 
   gegl_0_3 = callPackage ../development/libraries/gegl/3.0.nix { };
