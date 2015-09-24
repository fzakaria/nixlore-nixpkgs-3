From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taskwarrior-web: init at 1.1.11
Date: Thu, 24 Sep 2015 20:52:17 +0000
Message-ID: <10048.patch.7662ee17f8cb@nixpkgs.nixlore.dev>
In-Reply-To: <10048@nixpkgs.nixlore.dev>
References: <10048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10048/commits/7662ee17f8cb24c1091e1c1d13c597b19e5c7132
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/taskwarrior-web/Gemfile |   4 +
 .../misc/taskwarrior-web/Gemfile.lock         |  50 ++++++
 .../misc/taskwarrior-web/default.nix          |  22 +++
 .../misc/taskwarrior-web/gemset.nix           | 160 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 5 files changed, 240 insertions(+)
 create mode 100644 pkgs/applications/misc/taskwarrior-web/Gemfile
 create mode 100644 pkgs/applications/misc/taskwarrior-web/Gemfile.lock
 create mode 100644 pkgs/applications/misc/taskwarrior-web/default.nix
 create mode 100644 pkgs/applications/misc/taskwarrior-web/gemset.nix

diff --git a/pkgs/applications/misc/taskwarrior-web/Gemfile b/pkgs/applications/misc/taskwarrior-web/Gemfile
new file mode 100644
index 000000000000..f9dad0386869
--- /dev/null
+++ b/pkgs/applications/misc/taskwarrior-web/Gemfile
@@ -0,0 +1,4 @@
+source 'http://rubygems.org'
+
+gem 'taskwarrior-web'
+
diff --git a/pkgs/applications/misc/taskwarrior-web/Gemfile.lock b/pkgs/applications/misc/taskwarrior-web/Gemfile.lock
new file mode 100644
index 000000000000..317e8749f454
--- /dev/null
+++ b/pkgs/applications/misc/taskwarrior-web/Gemfile.lock
@@ -0,0 +1,50 @@
+GEM
+  remote: http://rubygems.org/
+  specs:
+    activesupport (3.2.22)
+      i18n (~> 0.6, >= 0.6.4)
+      multi_json (~> 1.0)
+    blockenspiel (0.4.5)
+    i18n (0.7.0)
+    json (1.7.7)
+    multi_json (1.11.2)
+    parseconfig (1.0.6)
+    rack (1.6.4)
+    rack-flash3 (1.0.5)
+      rack
+    rack-protection (1.5.3)
+      rack
+    rinku (1.7.3)
+    simple-navigation (4.0.3)
+      activesupport (>= 2.3.2)
+    sinatra (1.4.6)
+      rack (~> 1.4)
+      rack-protection (~> 1.4)
+      tilt (>= 1.3, < 3)
+    sinatra-simple-navigation (4.0.0)
+      simple-navigation (>= 4.0.0)
+      sinatra (~> 1.0)
+    taskwarrior-web (1.1.11)
+      activesupport (~> 3)
+      json (~> 1.7.7)
+      parseconfig
+      rack-flash3
+      rinku
+      sinatra
+      sinatra-simple-navigation
+      vegas
+      versionomy
+    tilt (2.0.1)
+    vegas (0.1.11)
+      rack (>= 1.0.0)
+    versionomy (0.4.4)
+      blockenspiel (>= 0.4.5)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  taskwarrior-web
+
+BUNDLED WITH
+   1.10.6
diff --git a/pkgs/applications/misc/taskwarrior-web/default.nix b/pkgs/applications/misc/taskwarrior-web/default.nix
new file mode 100644
index 000000000000..b7552e6d11eb
--- /dev/null
+++ b/pkgs/applications/misc/taskwarrior-web/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, lib, bundlerEnv, ruby }:
+
+let
+  version = "1.1.11";
+in
+bundlerEnv {
+  name = "taskwarrior-web-${version}";
+
+  inherit ruby;
+
+  gemfile   = ./Gemfile;
+  lockfile  = ./Gemfile.lock;
+  gemset    = ./gemset.nix;
+
+  meta = with lib; {
+    description = "A Web Interface for Taskwarrior";
+    homepage    = http://http://theunraveler.com/taskwarrior-web/;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/misc/taskwarrior-web/gemset.nix b/pkgs/applications/misc/taskwarrior-web/gemset.nix
new file mode 100644
index 000000000000..6fa6e12b26ee
--- /dev/null
+++ b/pkgs/applications/misc/taskwarrior-web/gemset.nix
@@ -0,0 +1,160 @@
+{
+  "activesupport" = {
+    version = "3.2.22";
+    source = {
+      type = "gem";
+      sha256 = "1rs7x6gdvmj723ahqmrkla4d3sdlf0fbiwjvfpyha6za73qakhmj";
+    };
+    dependencies = [
+      "i18n"
+      "multi_json"
+    ];
+  };
+  "blockenspiel" = {
+    version = "0.4.5";
+    source = {
+      type = "gem";
+      sha256 = "0gx5dbjrl6p3qxphczy0iv04alny38m6dfqbhkxpwbmzkz41y7rj";
+    };
+  };
+  "i18n" = {
+    version = "0.7.0";
+    source = {
+      type = "gem";
+      sha256 = "1i5z1ykl8zhszsxcs8mzl8d0dxgs3ylz8qlzrw74jb0gplkx6758";
+    };
+  };
+  "json" = {
+    version = "1.7.7";
+    source = {
+      type = "gem";
+      sha256 = "1v5pn3g9ignbgrfl72dbf7bzvxsm90ybp24fa3bm9cv5cpa2ww7x";
+    };
+  };
+  "multi_json" = {
+    version = "1.11.2";
+    source = {
+      type = "gem";
+      sha256 = "1rf3l4j3i11lybqzgq2jhszq7fh7gpmafjzd14ymp9cjfxqg596r";
+    };
+  };
+  "parseconfig" = {
+    version = "1.0.6";
+    source = {
+      type = "gem";
+      sha256 = "1ghbi40pck7aa3x1493k0djiwl6wlsadvfyj4yvw1f6m18arvn3x";
+    };
+  };
+  "rack" = {
+    version = "1.6.4";
+    source = {
+      type = "gem";
+      sha256 = "09bs295yq6csjnkzj7ncj50i6chfxrhmzg1pk6p0vd2lb9ac8pj5";
+    };
+  };
+  "rack-flash3" = {
+    version = "1.0.5";
+    source = {
+      type = "gem";
+      sha256 = "0rim9afrns6s8zc4apiymncysyvijpdg18k57kdpz66p55jf4mqz";
+    };
+    dependencies = [
+      "rack"
+    ];
+  };
+  "rack-protection" = {
+    version = "1.5.3";
+    source = {
+      type = "gem";
+      sha256 = "0cvb21zz7p9wy23wdav63z5qzfn4nialik22yqp6gihkgfqqrh5r";
+    };
+    dependencies = [
+      "rack"
+    ];
+  };
+  "rinku" = {
+    version = "1.7.3";
+    source = {
+      type = "gem";
+      sha256 = "1jh6nys332brph55i6x6cil6swm086kxjw34wq131nl6mwryqp7b";
+    };
+  };
+  "simple-navigation" = {
+    version = "4.0.3";
+    source = {
+      type = "gem";
+      sha256 = "17hxg004kdhnkfczz3rify9748glicpd83nrhm6kxx143ncvslgv";
+    };
+    dependencies = [
+      "activesupport"
+    ];
+  };
+  "sinatra" = {
+    version = "1.4.6";
+    source = {
+      type = "gem";
+      sha256 = "1hhmwqc81ram7lfwwziv0z70jh92sj1m7h7s9fr0cn2xq8mmn8l7";
+    };
+    dependencies = [
+      "rack"
+      "rack-protection"
+      "tilt"
+    ];
+  };
+  "sinatra-simple-navigation" = {
+    version = "4.0.0";
+    source = {
+      type = "gem";
+      sha256 = "0shw1z8nbdrihjd6ycpsr5d8f53hc1vr6gjzmf8gfc36ncfvbdb2";
+    };
+    dependencies = [
+      "simple-navigation"
+      "sinatra"
+    ];
+  };
+  "taskwarrior-web" = {
+    version = "1.1.11";
+    source = {
+      type = "gem";
+      sha256 = "1pk9ls5735p01zrlgk2kcb0xhpickmnqmniv8g776vg7ffsl65mj";
+    };
+    dependencies = [
+      "activesupport"
+      "json"
+      "parseconfig"
+      "rack-flash3"
+      "rinku"
+      "sinatra"
+      "sinatra-simple-navigation"
+      "vegas"
+      "versionomy"
+    ];
+  };
+  "tilt" = {
+    version = "2.0.1";
+    source = {
+      type = "gem";
+      sha256 = "1qc1k2r6whnb006m10751dyz3168cq72vj8mgp5m2hpys8n6xp3k";
+    };
+  };
+  "vegas" = {
+    version = "0.1.11";
+    source = {
+      type = "gem";
+      sha256 = "0kzv0v1zb8vvm188q4pqwahb6468bmiamn6wpsbiq6r5i69s1bs5";
+    };
+    dependencies = [
+      "rack"
+    ];
+  };
+  "versionomy" = {
+    version = "0.4.4";
+    source = {
+      type = "gem";
+      sha256 = "0ikp6br7d8zrba63270hxh427cc3s3pa5hrs4ayjgp3ipx8mfq2f";
+    };
+    dependencies = [
+      "blockenspiel"
+    ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0607bc278519..41273c430a6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12786,6 +12786,10 @@ let
 
   taskwarrior = callPackage ../applications/misc/taskwarrior { };
 
+  taskwarrior-web = callPackage ../applications/misc/taskwarrior-web {
+    ruby = ruby_2_0_0;
+ };
+
   taskserver = callPackage ../servers/misc/taskserver { };
 
   telegram-cli = callPackage ../applications/networking/instant-messengers/telegram-cli/default.nix { };
