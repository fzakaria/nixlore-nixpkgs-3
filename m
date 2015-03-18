From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add t, command line tool for twitter
Date: Wed, 18 Mar 2015 20:01:47 +0000
Message-ID: <6884.patch.414dbacfa775@nixpkgs.nixlore.dev>
In-Reply-To: <6884@nixpkgs.nixlore.dev>
References: <6884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6884/commits/414dbacfa77528d6e819cbc65ee3e12370d8da3e
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/t/Gemfile       |   3 +
 pkgs/tools/misc/t/Gemfile.lock  |  52 +++++++++
 pkgs/tools/misc/t/default.nix   |  18 ++++
 pkgs/tools/misc/t/gemset.nix    | 185 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |   2 +
 5 files changed, 260 insertions(+)
 create mode 100644 pkgs/tools/misc/t/Gemfile
 create mode 100644 pkgs/tools/misc/t/Gemfile.lock
 create mode 100644 pkgs/tools/misc/t/default.nix
 create mode 100644 pkgs/tools/misc/t/gemset.nix

diff --git a/pkgs/tools/misc/t/Gemfile b/pkgs/tools/misc/t/Gemfile
new file mode 100644
index 000000000000..3a31c54c5a78
--- /dev/null
+++ b/pkgs/tools/misc/t/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem 't'
diff --git a/pkgs/tools/misc/t/Gemfile.lock b/pkgs/tools/misc/t/Gemfile.lock
new file mode 100644
index 000000000000..d85f5a1a7526
--- /dev/null
+++ b/pkgs/tools/misc/t/Gemfile.lock
@@ -0,0 +1,52 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    addressable (2.3.7)
+    buftok (0.2.0)
+    equalizer (0.0.9)
+    faraday (0.9.1)
+      multipart-post (>= 1.2, < 3)
+    geokit (1.9.0)
+      multi_json (>= 1.3.2)
+    htmlentities (4.3.3)
+    http (0.6.3)
+      http_parser.rb (~> 0.6.0)
+    http_parser.rb (0.6.0)
+    json (1.8.2)
+    launchy (2.4.3)
+      addressable (~> 2.3)
+    memoizable (0.4.2)
+      thread_safe (~> 0.3, >= 0.3.1)
+    multi_json (1.11.0)
+    multipart-post (2.0.0)
+    naught (1.0.0)
+    oauth (0.4.7)
+    retryable (2.0.1)
+    simple_oauth (0.3.1)
+    t (2.9.0)
+      geokit (>= 1.8.3, < 2)
+      htmlentities (~> 4.3)
+      launchy (~> 2.4)
+      oauth (~> 0.4.7)
+      retryable (~> 2.0)
+      thor (>= 0.19.1, < 2)
+      twitter (~> 5.13)
+    thor (0.19.1)
+    thread_safe (0.3.5)
+    twitter (5.14.0)
+      addressable (~> 2.3)
+      buftok (~> 0.2.0)
+      equalizer (~> 0.0.9)
+      faraday (~> 0.9.0)
+      http (~> 0.6.0)
+      http_parser.rb (~> 0.6.0)
+      json (~> 1.8)
+      memoizable (~> 0.4.0)
+      naught (~> 1.0)
+      simple_oauth (~> 0.3.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  t
diff --git a/pkgs/tools/misc/t/default.nix b/pkgs/tools/misc/t/default.nix
new file mode 100644
index 000000000000..10db8764f89d
--- /dev/null
+++ b/pkgs/tools/misc/t/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, lib, bundlerEnv, ruby }:
+
+bundlerEnv {
+  name = "t-2.9.0";
+
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+
+  meta = with lib; {
+    description = "A command-line power tool for Twitter.";
+    homepage    = http://sferik.github.io/t/;
+    license     = with licenses; asl20;
+    maintainers = with maintainers; [ offline ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/misc/t/gemset.nix b/pkgs/tools/misc/t/gemset.nix
new file mode 100644
index 000000000000..6c721111c67e
--- /dev/null
+++ b/pkgs/tools/misc/t/gemset.nix
@@ -0,0 +1,185 @@
+{
+  "addressable" = {
+    version = "2.3.7";
+    source = {
+      type = "gem";
+      sha256 = "1x1401m59snw59c2bxr10jj10z1n4r4jvz8c55d0c3sh2smbl8kh";
+    };
+  };
+  "buftok" = {
+    version = "0.2.0";
+    source = {
+      type = "gem";
+      sha256 = "1rzsy1vy50v55x9z0nivf23y0r9jkmq6i130xa75pq9i8qrn1mxs";
+    };
+  };
+  "equalizer" = {
+    version = "0.0.9";
+    source = {
+      type = "gem";
+      sha256 = "1i6vfh2lzyrvvm35qa9cf3xh2gxj941x0v78pp0c7bwji3f5hawr";
+    };
+  };
+  "faraday" = {
+    version = "0.9.1";
+    source = {
+      type = "gem";
+      sha256 = "1h33znnfzxpscgpq28i9fcqijd61h61zgs3gabpdgqfa1043axsn";
+    };
+    dependencies = [
+      "multipart-post"
+    ];
+  };
+  "geokit" = {
+    version = "1.9.0";
+    source = {
+      type = "gem";
+      sha256 = "1bpkjz2q8hm7i4mrrp1if51zq6fz3qkqj55qwlb7jh9jlgyvjmqy";
+    };
+    dependencies = [
+      "multi_json"
+    ];
+  };
+  "htmlentities" = {
+    version = "4.3.3";
+    source = {
+      type = "gem";
+      sha256 = "0v4m2pn6q2h7iqdkxk9z3j4828harcjgk1h77v9i4x87avv5130p";
+    };
+  };
+  "http" = {
+    version = "0.6.3";
+    source = {
+      type = "gem";
+      sha256 = "0wmj5i1l0f6ajhs8wi1h3sdwhrl00llrpsmh6xs9dwjm2amvdvxv";
+    };
+    dependencies = [
+      "http_parser.rb"
+    ];
+  };
+  "http_parser.rb" = {
+    version = "0.6.0";
+    source = {
+      type = "gem";
+      sha256 = "15nidriy0v5yqfjsgsra51wmknxci2n2grliz78sf9pga3n0l7gi";
+    };
+  };
+  "json" = {
+    version = "1.8.2";
+    source = {
+      type = "gem";
+      sha256 = "0zzvv25vjikavd3b1bp6lvbgj23vv9jvmnl4vpim8pv30z8p6vr5";
+    };
+  };
+  "launchy" = {
+    version = "2.4.3";
+    source = {
+      type = "gem";
+      sha256 = "190lfbiy1vwxhbgn4nl4dcbzxvm049jwc158r2x7kq3g5khjrxa2";
+    };
+    dependencies = [
+      "addressable"
+    ];
+  };
+  "memoizable" = {
+    version = "0.4.2";
+    source = {
+      type = "gem";
+      sha256 = "0v42bvghsvfpzybfazl14qhkrjvx0xlmxz0wwqc960ga1wld5x5c";
+    };
+    dependencies = [
+      "thread_safe"
+    ];
+  };
+  "multi_json" = {
+    version = "1.11.0";
+    source = {
+      type = "gem";
+      sha256 = "1mg3hp17ch8bkf3ndj40s50yjs0vrqbfh3aq5r02jkpjkh23wgxl";
+    };
+  };
+  "multipart-post" = {
+    version = "2.0.0";
+    source = {
+      type = "gem";
+      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
+    };
+  };
+  "naught" = {
+    version = "1.0.0";
+    source = {
+      type = "gem";
+      sha256 = "04m6hh63c96kcnzwy5mpl826yn6sm465zz1z87mmsig86gqi1izd";
+    };
+  };
+  "oauth" = {
+    version = "0.4.7";
+    source = {
+      type = "gem";
+      sha256 = "1k5j09p3al3clpjl6lax62qmhy43f3j3g7i6f9l4dbs6r5vpv95w";
+    };
+  };
+  "retryable" = {
+    version = "2.0.1";
+    source = {
+      type = "gem";
+      sha256 = "0wg4vh76cmhwzwrgd0k6kbx4dlp4r98l8yizr72lmzph187dg48f";
+    };
+  };
+  "simple_oauth" = {
+    version = "0.3.1";
+    source = {
+      type = "gem";
+      sha256 = "0dw9ii6m7wckml100xhjc6vxpjcry174lbi9jz5v7ibjr3i94y8l";
+    };
+  };
+  "t" = {
+    version = "2.9.0";
+    source = {
+      type = "gem";
+      sha256 = "0qdsyblnnan2wcvql2mzg10jaj3gfv5pbfac54b1y7qkr56dc4dv";
+    };
+    dependencies = [
+      "geokit"
+      "htmlentities"
+      "launchy"
+      "oauth"
+      "retryable"
+      "thor"
+      "twitter"
+    ];
+  };
+  "thor" = {
+    version = "0.19.1";
+    source = {
+      type = "gem";
+      sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
+    };
+  };
+  "thread_safe" = {
+    version = "0.3.5";
+    source = {
+      type = "gem";
+      sha256 = "1hq46wqsyylx5afkp6jmcihdpv4ynzzq9ygb6z2pb1cbz5js0gcr";
+    };
+  };
+  "twitter" = {
+    version = "5.14.0";
+    source = {
+      type = "gem";
+      sha256 = "0vx7x3fmwgk3axqyw9hyf6yh99kx3ssdy14w2686hz7c4v3qwlc5";
+    };
+    dependencies = [
+      "addressable"
+      "buftok"
+      "equalizer"
+      "faraday"
+      "http"
+      "http_parser.rb"
+      "json"
+      "memoizable"
+      "naught"
+      "simple_oauth"
+    ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 657f3ac44c52..c77792b4e82e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2748,6 +2748,8 @@ let
 
   swaks = callPackage ../tools/networking/swaks { };
 
+  t = callPackage ../tools/misc/t { };
+
   t1utils = callPackage ../tools/misc/t1utils { };
 
   tarsnap = callPackage ../tools/backup/tarsnap { };
