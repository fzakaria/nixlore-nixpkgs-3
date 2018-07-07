From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-cli: init at 0.6.2
Date: Sat, 07 Jul 2018 09:53:19 +0000
Message-ID: <43138.patch.1895920fffa7@nixpkgs.nixlore.dev>
In-Reply-To: <43138@nixpkgs.nixlore.dev>
References: <43138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43138/commits/1895920fffa7ec589acf7d12ebd96a42d836f00e
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/github/github-cli/Gemfile           |   2 +
 .../tools/github/github-cli/Gemfile.lock      |  42 ++++++
 .../tools/github/github-cli/default.nix       |  19 +++
 .../tools/github/github-cli/gemset.nix        | 128 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 193 insertions(+)
 create mode 100644 pkgs/development/tools/github/github-cli/Gemfile
 create mode 100644 pkgs/development/tools/github/github-cli/Gemfile.lock
 create mode 100644 pkgs/development/tools/github/github-cli/default.nix
 create mode 100644 pkgs/development/tools/github/github-cli/gemset.nix

diff --git a/pkgs/development/tools/github/github-cli/Gemfile b/pkgs/development/tools/github/github-cli/Gemfile
new file mode 100644
index 000000000000..b435b502eb2d
--- /dev/null
+++ b/pkgs/development/tools/github/github-cli/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'github_cli'
diff --git a/pkgs/development/tools/github/github-cli/Gemfile.lock b/pkgs/development/tools/github/github-cli/Gemfile.lock
new file mode 100644
index 000000000000..84b7f7390802
--- /dev/null
+++ b/pkgs/development/tools/github/github-cli/Gemfile.lock
@@ -0,0 +1,42 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    addressable (2.5.2)
+      public_suffix (>= 2.0.2, < 4.0)
+    descendants_tracker (0.0.4)
+      thread_safe (~> 0.3, >= 0.3.1)
+    faraday (0.12.2)
+      multipart-post (>= 1.2, < 3)
+    github_api (0.18.2)
+      addressable (~> 2.4)
+      descendants_tracker (~> 0.0.4)
+      faraday (~> 0.8)
+      hashie (~> 3.5, >= 3.5.2)
+      oauth2 (~> 1.0)
+    github_cli (0.6.2)
+      github_api (~> 0.10)
+      tty (~> 0.0.10)
+    hashie (3.5.7)
+    jwt (1.5.6)
+    multi_json (1.13.1)
+    multi_xml (0.6.0)
+    multipart-post (2.0.0)
+    oauth2 (1.4.0)
+      faraday (>= 0.8, < 0.13)
+      jwt (~> 1.0)
+      multi_json (~> 1.3)
+      multi_xml (~> 0.5)
+      rack (>= 1.2, < 3)
+    public_suffix (3.0.2)
+    rack (2.0.5)
+    thread_safe (0.3.6)
+    tty (0.0.11)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  github_cli
+
+BUNDLED WITH
+   1.14.6
diff --git a/pkgs/development/tools/github/github-cli/default.nix b/pkgs/development/tools/github/github-cli/default.nix
new file mode 100644
index 000000000000..ef6a34329301
--- /dev/null
+++ b/pkgs/development/tools/github/github-cli/default.nix
@@ -0,0 +1,19 @@
+{ lib, bundlerEnv, ruby }:
+
+bundlerEnv rec {
+  name = "github-cli-${version}";
+
+  version = (import gemset).github_cli.version;
+  inherit ruby;
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+  gemset = ./gemset.nix;
+
+  meta = with lib; {
+    description = "CLI-based access to GitHub API v3";
+    homepage    = https://github.com/piotrmurach/github_cli;
+    license     = with licenses; apsl20;
+    maintainers = with maintainers; [ offline ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/github/github-cli/gemset.nix b/pkgs/development/tools/github/github-cli/gemset.nix
new file mode 100644
index 000000000000..a47e582256b4
--- /dev/null
+++ b/pkgs/development/tools/github/github-cli/gemset.nix
@@ -0,0 +1,128 @@
+{
+  addressable = {
+    dependencies = ["public_suffix"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0viqszpkggqi8hq87pqp0xykhvz60g99nwmkwsb0v45kc2liwxvk";
+      type = "gem";
+    };
+    version = "2.5.2";
+  };
+  descendants_tracker = {
+    dependencies = ["thread_safe"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15q8g3fcqyb41qixn6cky0k3p86291y7xsh1jfd851dvrza1vi79";
+      type = "gem";
+    };
+    version = "0.0.4";
+  };
+  faraday = {
+    dependencies = ["multipart-post"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "157c4cmb5g1b3ny6k9qf9z57rfijl54fcq3hnqqf6g31g1m096b2";
+      type = "gem";
+    };
+    version = "0.12.2";
+  };
+  github_api = {
+    dependencies = ["addressable" "descendants_tracker" "faraday" "hashie" "oauth2"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04x8mlvinl17wfw6r71c9jbh7g78ziiwvsqv20ylyjzybr7x0w6s";
+      type = "gem";
+    };
+    version = "0.18.2";
+  };
+  github_cli = {
+    dependencies = ["github_api" "tty"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xd4waq2yq4ywx6vqyyr60hzh6jkibax8v61ndyk6mz904p9cf77";
+      type = "gem";
+    };
+    version = "0.6.2";
+  };
+  hashie = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hh5lybf8hm7d7xs4xm8hxvm8xqrs2flc8fnwkrclaj746izw6xb";
+      type = "gem";
+    };
+    version = "3.5.7";
+  };
+  jwt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "124zz1142bi2if7hl5pcrcamwchv4icyr5kaal9m2q6wqbdl6aw4";
+      type = "gem";
+    };
+    version = "1.5.6";
+  };
+  multi_json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rl0qy4inf1mp8mybfk56dfga0mvx97zwpmq5xmiwl5r770171nv";
+      type = "gem";
+    };
+    version = "1.13.1";
+  };
+  multi_xml = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lmd4f401mvravi1i1yq7b2qjjli0yq7dfc4p1nj5nwajp7r6hyj";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  multipart-post = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  oauth2 = {
+    dependencies = ["faraday" "jwt" "multi_json" "multi_xml" "rack"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "094hmmfms8vpm6nwglpl7jmlv85nlfzl0kik4fizgx1rg70a6mr5";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  public_suffix = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1x5h1dh1i3gwc01jbg01rly2g6a1qwhynb1s8a30ic507z1nh09s";
+      type = "gem";
+    };
+    version = "3.0.2";
+  };
+  rack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "158hbn7rlc3czp2vivvam44dv6vmzz16qrh5dbzhfxbfsgiyrqw1";
+      type = "gem";
+    };
+    version = "2.0.5";
+  };
+  thread_safe = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
+      type = "gem";
+    };
+    version = "0.3.6";
+  };
+  tty = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1x1zw00xfmv33g02b1f5i0g71z07gh82ql2iacxy2d2s098cazi3";
+      type = "gem";
+    };
+    version = "0.0.11";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7084b0a5fd2..39a6e65b94fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8115,6 +8115,8 @@ with pkgs;
 
   github-release = callPackage ../development/tools/github/github-release { };
 
+  github-cli = callPackage ../development/tools/github/github-cli { };
+
   global = callPackage ../development/tools/misc/global { };
 
   gnome-doc-utils = callPackage ../development/tools/documentation/gnome-doc-utils {};
