From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chefdk: 2.4.17 -> 3.3.23
Date: Mon, 08 Oct 2018 13:30:40 +0000
Message-ID: <48046.patch.9139689872f5@nixpkgs.nixlore.dev>
In-Reply-To: <48046@nixpkgs.nixlore.dev>
References: <48046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48046/commits/9139689872f588797ec750b1eb2bc06562b7b140
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/chefdk/Gemfile      |  153 +-
 pkgs/development/tools/chefdk/Gemfile.lock |  787 ++++++--
 pkgs/development/tools/chefdk/default.nix  |   11 +-
 pkgs/development/tools/chefdk/gemset.nix   | 1930 ++++++++++++++++----
 4 files changed, 2326 insertions(+), 555 deletions(-)

diff --git a/pkgs/development/tools/chefdk/Gemfile b/pkgs/development/tools/chefdk/Gemfile
index 4d9640c8e9f9..8aae574dd3a4 100644
--- a/pkgs/development/tools/chefdk/Gemfile
+++ b/pkgs/development/tools/chefdk/Gemfile
@@ -1,17 +1,136 @@
-source 'https://rubygems.org'
-
-gem 'chef-dk', '2.4.17'
-gem 'pry'
-gem 'test-kitchen'
-gem 'inspec'
-gem 'kitchen-inspec'
-gem 'kitchen-vagrant'
-gem 'berkshelf'
-gem 'chef-vault'
-gem 'foodcritic'
-gem 'ohai'
-gem 'rubocop'
-gem 'knife-spork'
-gem 'fauxhai'
-gem 'chefspec'
-gem 'chef-provisioning'
+#
+# Copyright:: Copyright (c) 2014-2016 Chef Software Inc.
+# License:: Apache License, Version 2.0
+#
+# Licensed under the Apache License, Version 2.0 (the "License");
+# you may not use this file except in compliance with the License.
+# You may obtain a copy of the License at
+#
+#     http://www.apache.org/licenses/LICENSE-2.0
+#
+# Unless required by applicable law or agreed to in writing, software
+# distributed under the License is distributed on an "AS IS" BASIS,
+# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+# See the License for the specific language governing permissions and
+# limitations under the License.
+#
+
+source "https://rubygems.org"
+
+gem "chef-dk"
+gem "rspec-core", '~> 3.0'
+gem "rspec-expectations", '~> 3.0'
+gem "rspec-mocks", '~> 3.0'
+gem "bundler"
+
+group(:omnibus_package, :development, :test) do
+  gem "rake"
+  gem "pry"
+  gem "rdoc"
+  gem "yard"
+  gem "guard"
+  gem "cookstyle", ">= 2.0.0"
+  gem "foodcritic", ">= 12.1"
+  gem "ffi-libarchive"
+end
+
+group(:dep_selector) do
+  gem "dep_selector"
+  gem "dep-selector-libgecode"
+end
+
+# We tend to track latest stable release without pinning.
+# In order to prevent the depsolver from downgrading we pin some floors with ">=".
+# We should only be using "~>" to work around bugs, or temporarily pinning some tech debt.
+# We equality pin the chef gem itself to assert which version we're shipping.
+group(:omnibus_package) do
+  gem "appbundler"
+  gem "berkshelf", ">= 7.0.5"
+  gem "chef-provisioning", ">= 2.7.1", group: :provisioning
+  gem "chef-provisioning-aws", ">= 3.0.2", group: :provisioning
+  gem "chef-provisioning-fog", ">= 0.26.1", group: :provisioning
+  gem "chef-vault", ">= 3.4.1"
+  # Expeditor manages the version of chef released to Rubygems. We only release 'stable' chef
+  # gems to Rubygems now, so letting this float on latest should always give us the latest
+  # stable release. May have to re-pin around major version bumping time, or during patch
+  # fixes.
+  gem "chef", "= 14.5.33"
+  gem "cheffish", ">= 14.0.1"
+  gem "chefspec", ">= 7.3.0"
+  gem "fauxhai", ">= 6.5.0"
+  gem "inspec", ">= 2.2.55"
+  gem "kitchen-azurerm", ">= 0.14"
+  gem "kitchen-ec2", ">= 2.2.2"
+  gem "kitchen-digitalocean", ">= 0.10.0"
+  gem "kitchen-dokken", ">= 2.6.7"
+  gem "kitchen-google", ">= 1.5.0"
+  gem "kitchen-hyperv", ">= 0.5.1"
+  gem "kitchen-inspec", ">= 0.23.1"
+  gem "kitchen-vagrant", ">= 1.3.2"
+  gem "knife-acl", ">= 1.0.3"
+  gem "knife-ec2", ">= 0.19.10"
+  gem "knife-google", ">= 3.3.0"
+  gem "knife-tidy", ">= 1.2.0"
+  gem "knife-windows", ">= 1.9.1"
+  gem "knife-opc", ">= 0.4.0"
+  gem "knife-vsphere", ">= 2.1.1"
+  gem "mixlib-archive", ">= 0.4.16"
+  gem "ohai", ">= 14.0.29"
+  gem "net-ssh", ">= 4.2.0"
+  gem "test-kitchen", ">= 1.23.0"
+  gem "listen"
+  gem "dco"
+
+  # Right now we must import chef-apply as a gem into the ChefDK because this is where all the gem
+  # dependency resolution occurs. Putting it elsewhere endangers older ChefDK issues of gem version
+  # conflicts post-build.
+  gem "chef-apply"
+
+  # For Delivery build node
+  gem "chef-sugar"
+  gem "mixlib-versioning"
+  gem "artifactory"
+  gem "opscode-pushy-client", ">= 2.4.11"
+  gem "ffi-rzmq-core"
+  gem "knife-push"
+
+  # All of the following used to be software definitions we included:
+  gem "knife-spork"
+  gem "mixlib-install"
+  gem "nokogiri"
+  gem "pry-byebug"
+  gem "pry-remote"
+  gem "pry-stack_explorer"
+  gem "rb-readline"
+  gem "rubocop"
+  gem "winrm-fs"
+  gem "winrm-elevated"
+  gem "cucumber"
+  gem "stove"
+end
+
+# Everything except AIX
+group(:ruby_prof) do
+  gem "ruby-prof"
+end
+
+# Everything except AIX and Windows
+group(:ruby_shadow) do
+  gem "ruby-shadow", platform: :ruby
+end
+
+gem "chefstyle", group: :test
+
+# TODO delete this when we figure out how to include the pushy windows dependencies
+# correctly
+platforms :mswin, :mingw do
+  gem "rdp-ruby-wmi"
+  gem "windows-api"
+  gem "windows-pr"
+  gem "win32-api"
+  gem "win32-dir"
+  gem "win32-event"
+  gem "win32-mutex"
+  gem "win32-process", "~> 0.8.2"
+  gem "win32-service"
+end
diff --git a/pkgs/development/tools/chefdk/Gemfile.lock b/pkgs/development/tools/chefdk/Gemfile.lock
index 139649b78f14..d8e7cd9d0e08 100644
--- a/pkgs/development/tools/chefdk/Gemfile.lock
+++ b/pkgs/development/tools/chefdk/Gemfile.lock
@@ -1,90 +1,164 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    activesupport (5.2.1)
+      concurrent-ruby (~> 1.0, >= 1.0.2)
+      i18n (>= 0.7, < 2)
+      minitest (~> 5.1)
+      tzinfo (~> 1.1)
     addressable (2.5.2)
       public_suffix (>= 2.0.2, < 4.0)
     app_conf (0.4.2)
-    ast (2.3.0)
-    backports (3.10.3)
-    berkshelf (6.3.1)
-      buff-config (~> 2.0)
-      buff-extensions (~> 2.0)
-      chef (>= 12.7.2)
+    appbundler (0.11.6)
+      mixlib-cli (~> 1.4)
+      mixlib-shellout (~> 2.0)
+    artifactory (2.8.2)
+    ast (2.4.0)
+    aws-sdk (2.11.144)
+      aws-sdk-resources (= 2.11.144)
+    aws-sdk-core (2.11.144)
+      aws-sigv4 (~> 1.0)
+      jmespath (~> 1.0)
+    aws-sdk-resources (2.11.144)
+      aws-sdk-core (= 2.11.144)
+    aws-sigv4 (1.0.3)
+    axiom-types (0.1.1)
+      descendants_tracker (~> 0.0.4)
+      ice_nine (~> 0.11.0)
+      thread_safe (~> 0.3, >= 0.3.1)
+    azure_graph_rbac (0.17.0)
+      ms_rest_azure (~> 0.11.0)
+    azure_mgmt_network (0.17.3)
+      ms_rest_azure (~> 0.11.0)
+    azure_mgmt_resources (0.17.1)
+      ms_rest_azure (~> 0.11.0)
+    backports (3.11.4)
+    berkshelf (7.0.6)
+      chef (>= 13.6.52)
+      chef-config
       cleanroom (~> 1.0)
       concurrent-ruby (~> 1.0)
-      faraday (~> 0.9)
-      httpclient (~> 2.7)
-      minitar (~> 0.5, >= 0.5.4)
+      minitar (>= 0.6)
       mixlib-archive (~> 0.4)
+      mixlib-config (>= 2.2.5)
       mixlib-shellout (~> 2.0)
       octokit (~> 4.0)
       retryable (~> 2.0)
-      ridley (~> 5.0)
       solve (~> 4.0)
-      thor (~> 0.19, < 0.19.2)
-    buff-config (2.0.0)
-      buff-extensions (~> 2.0)
-      varia_model (~> 0.6)
-    buff-extensions (2.0.0)
-    buff-ignore (1.2.0)
-    buff-ruby_engine (1.0.0)
-    buff-shell_out (1.1.0)
-      buff-ruby_engine (~> 1.0)
+      thor (>= 0.20)
+    binding_of_caller (0.8.0)
+      debug_inspector (>= 0.0.1)
     builder (3.2.3)
-    celluloid (0.16.0)
-      timers (~> 4.0.0)
-    celluloid-io (0.16.2)
-      celluloid (>= 0.16.0)
-      nio4r (>= 1.1.0)
-    chef (13.6.4)
+    byebug (10.0.2)
+    chef (14.5.33)
       addressable
       bundler (>= 1.10)
-      chef-config (= 13.6.4)
+      chef-config (= 14.5.33)
       chef-zero (>= 13.0)
       diff-lcs (~> 1.2, >= 1.2.4)
       erubis (~> 2.7)
+      ffi (~> 1.9, >= 1.9.25)
       ffi-yajl (~> 2.2)
       highline (~> 1.6, >= 1.6.9)
       iniparse (~> 1.4)
-      iso8601 (~> 0.9.1)
+      iso8601 (~> 0.11.0)
       mixlib-archive (~> 0.4)
-      mixlib-authentication (~> 1.4)
+      mixlib-authentication (~> 2.1)
       mixlib-cli (~> 1.7)
-      mixlib-log (~> 1.3)
-      mixlib-shellout (~> 2.0)
+      mixlib-log (~> 2.0, >= 2.0.3)
+      mixlib-shellout (~> 2.4)
       net-sftp (~> 2.1, >= 2.1.2)
-      net-ssh (>= 2.9, < 5.0)
+      net-ssh (~> 4.2)
       net-ssh-multi (~> 1.2, >= 1.2.1)
-      ohai (~> 13.0)
+      ohai (~> 14.0)
       plist (~> 3.2)
       proxifier (~> 1.0)
-      rspec-core (~> 3.5)
-      rspec-expectations (~> 3.5)
-      rspec-mocks (~> 3.5)
+      rspec-core (~> 3.5, < 3.8)
+      rspec-expectations (~> 3.5, < 3.8)
+      rspec-mocks (~> 3.5, < 3.8)
       rspec_junit_formatter (~> 0.2.0)
       serverspec (~> 2.7)
       specinfra (~> 2.10)
       syslog-logger (~> 1.6)
       uuidtools (~> 2.1.5)
-    chef-config (13.6.4)
+    chef (14.5.33-universal-mingw32)
+      addressable
+      bundler (>= 1.10)
+      chef-config (= 14.5.33)
+      chef-zero (>= 13.0)
+      diff-lcs (~> 1.2, >= 1.2.4)
+      erubis (~> 2.7)
+      ffi (~> 1.9, >= 1.9.25)
+      ffi-yajl (~> 2.2)
+      highline (~> 1.6, >= 1.6.9)
+      iniparse (~> 1.4)
+      iso8601 (~> 0.11.0)
+      mixlib-archive (~> 0.4)
+      mixlib-authentication (~> 2.1)
+      mixlib-cli (~> 1.7)
+      mixlib-log (~> 2.0, >= 2.0.3)
+      mixlib-shellout (~> 2.4)
+      net-sftp (~> 2.1, >= 2.1.2)
+      net-ssh (~> 4.2)
+      net-ssh-multi (~> 1.2, >= 1.2.1)
+      ohai (~> 14.0)
+      plist (~> 3.2)
+      proxifier (~> 1.0)
+      rspec-core (~> 3.5, < 3.8)
+      rspec-expectations (~> 3.5, < 3.8)
+      rspec-mocks (~> 3.5, < 3.8)
+      rspec_junit_formatter (~> 0.2.0)
+      serverspec (~> 2.7)
+      specinfra (~> 2.10)
+      syslog-logger (~> 1.6)
+      uuidtools (~> 2.1.5)
+      win32-api (~> 1.5.3)
+      win32-dir (~> 0.5.0)
+      win32-event (~> 0.6.1)
+      win32-eventlog (= 0.6.3)
+      win32-mmap (~> 0.4.1)
+      win32-mutex (~> 0.4.2)
+      win32-process (~> 0.8.2)
+      win32-service (~> 1.0)
+      win32-taskscheduler (~> 1.0.0)
+      windows-api (~> 0.4.4)
+      wmi-lite (~> 1.0)
+    chef-api (0.8.0)
+      logify (~> 0.1)
+      mime-types
+    chef-apply (0.1.21)
+      chef (>= 14.0)
+      chef-dk (>= 3.0)
+      chef-telemetry
+      mixlib-cli
+      mixlib-config
+      mixlib-install
+      mixlib-log
+      pastel
+      r18n-desktop
+      toml-rb
+      train
+      tty-spinner
+    chef-config (14.5.33)
       addressable
       fuzzyurl
-      mixlib-config (~> 2.0)
+      mixlib-config (>= 2.2.12, < 3.0)
       mixlib-shellout (~> 2.0)
-    chef-dk (2.4.17)
+      tomlrb (~> 1.2)
+    chef-dk (3.3.23)
       addressable (>= 2.3.5, < 2.6)
-      chef (~> 13.0)
+      chef (~> 14.0)
       chef-provisioning (~> 2.0)
       cookbook-omnifetch (~> 0.5)
       diff-lcs (~> 1.0)
       ffi-yajl (>= 1.0, < 3.0)
-      minitar (~> 0.5.4)
+      minitar (~> 0.6)
       mixlib-cli (~> 1.7)
       mixlib-shellout (~> 2.0)
       paint (~> 1.0)
       solve (> 2.0, < 5.0)
-    chef-provisioning (2.6.0)
-      cheffish (>= 4.0, < 14.0)
+    chef-provisioning (2.7.2)
+      cheffish (>= 4.0, < 15.0)
       inifile (>= 2.0.2)
       mixlib-install (>= 1.0)
       net-scp (~> 1.0)
@@ -93,123 +167,361 @@ GEM
       winrm (~> 2.0)
       winrm-elevated (~> 1.0)
       winrm-fs (~> 1.0)
-    chef-vault (3.3.0)
-    chef-zero (13.1.0)
+    chef-provisioning-aws (3.0.6)
+      aws-sdk (>= 2.2.18, < 3.0)
+      chef-provisioning (>= 1.0, < 3.0)
+      retryable (~> 2.0, >= 2.0.1)
+      ubuntu_ami (~> 0.4, >= 0.4.1)
+    chef-provisioning-fog (0.26.1)
+      chef-provisioning (>= 1.0, < 3.0)
+      cheffish (>= 13.1.0, < 15.0)
+      fog-digitalocean
+      fog-joyent
+      fog-openstack
+      fog-rackspace
+      fog-scaleway
+      fog-softlayer
+      fog-xenserver
+      retryable
+      winrm-elevated
+    chef-sugar (4.1.0)
+    chef-telemetry (0.1.0)
+      chef-config
+      concurrent-ruby (~> 1.0)
+      ffi-yajl (~> 2.2)
+      http (~> 2.2)
+    chef-vault (3.4.2)
+    chef-zero (14.0.6)
       ffi-yajl (~> 2.2)
       hashie (>= 2.0, < 4.0)
-      mixlib-log (~> 1.3)
+      mixlib-log (~> 2.0)
       rack (~> 2.0)
       uuidtools (~> 2.1)
-    cheffish (13.1.0)
-      chef-zero (~> 13.0)
+    cheffish (14.0.1)
+      chef-zero (~> 14.0)
       net-ssh
-    chefspec (7.1.1)
-      chef (>= 12.14.89)
-      fauxhai (>= 4, < 6)
+    chefspec (7.3.2)
+      chef (>= 12.16.42)
+      fauxhai (>= 4)
       rspec (~> 3.0)
+    chefstyle (0.10.0)
+      rubocop (= 0.55.0)
+    citrus (3.0.2)
     cleanroom (1.0.0)
     coderay (1.1.2)
+    coercible (1.0.0)
+      descendants_tracker (~> 0.0.1)
     concurrent-ruby (1.0.5)
     cookbook-omnifetch (0.8.0)
       mixlib-archive (~> 0.4)
-    cucumber-core (3.1.0)
+    cookstyle (3.0.0)
+      rubocop (= 0.55.0)
+    cucumber (3.1.2)
+      builder (>= 2.1.2)
+      cucumber-core (~> 3.2.0)
+      cucumber-expressions (~> 6.0.1)
+      cucumber-wire (~> 0.0.1)
+      diff-lcs (~> 1.3)
+      gherkin (~> 5.1.0)
+      multi_json (>= 1.7.5, < 2.0)
+      multi_test (>= 0.1.2)
+    cucumber-core (3.2.1)
       backports (>= 3.8.0)
       cucumber-tag_expressions (~> 1.1.0)
-      gherkin (>= 5.0.0)
+      gherkin (~> 5.0)
+    cucumber-expressions (6.0.1)
     cucumber-tag_expressions (1.1.1)
+    cucumber-wire (0.0.1)
+    dco (1.0.1)
+      git (~> 1.3)
+      thor (~> 0.19)
+    debug_inspector (0.0.3)
+    declarative (0.0.10)
+    declarative-option (0.1.0)
+    dep-selector-libgecode (1.3.1)
+    dep_selector (1.0.6)
+      dep-selector-libgecode (~> 1.0)
+      ffi (~> 1.9)
+    descendants_tracker (0.0.4)
+      thread_safe (~> 0.3, >= 0.3.1)
     diff-lcs (1.3)
-    diffy (3.2.0)
-    docker-api (1.34.0)
+    diffy (3.2.1)
+    docker-api (1.34.2)
       excon (>= 0.47.0)
       multi_json
+    domain_name (0.5.20180417)
+      unf (>= 0.0.5, < 1.0.0)
+    droplet_kit (2.5.0)
+      activesupport (> 3.0, < 6)
+      faraday (~> 0.9)
+      kartograph (~> 0.2.3)
+      resource_kit (~> 0.1.5)
+      virtus (~> 1.0.3)
+    equalizer (0.0.11)
+    equatable (0.5.0)
     erubis (2.7.0)
-    excon (0.59.0)
-    faraday (0.13.1)
+    excon (0.62.0)
+    faraday (0.15.3)
       multipart-post (>= 1.2, < 3)
-    fauxhai (5.5.0)
+    faraday-cookie_jar (0.0.6)
+      faraday (>= 0.7.4)
+      http-cookie (~> 1.0.0)
+    faraday_middleware (0.12.2)
+      faraday (>= 0.7.4, < 1.0)
+    fauxhai (6.7.0)
       net-ssh
-    ffi (1.9.18)
+    ffi (1.9.25)
+    ffi (1.9.25-x64-mingw32)
+    ffi (1.9.25-x86-mingw32)
+    ffi-libarchive (0.4.2)
+      ffi (~> 1.0)
+    ffi-rzmq (2.0.6)
+      ffi-rzmq-core (>= 1.0.6)
+    ffi-rzmq-core (1.0.6)
+      ffi
+    ffi-win32-extensions (1.0.3)
+      ffi
     ffi-yajl (2.3.1)
       libyajl2 (~> 1.2)
-    foodcritic (12.2.1)
-      cucumber-core (>= 1.3)
+    filesize (0.1.1)
+    fog-aws (2.0.1)
+      fog-core (~> 1.38)
+      fog-json (~> 1.0)
+      fog-xml (~> 0.1)
+      ipaddress (~> 0.8)
+    fog-core (1.45.0)
+      builder
+      excon (~> 0.58)
+      formatador (~> 0.2)
+    fog-digitalocean (0.4.0)
+      fog-core
+      fog-json
+      fog-xml
+      ipaddress (>= 0.5)
+    fog-joyent (0.0.1)
+      fog-core (~> 1.42)
+      fog-json (>= 1.0)
+    fog-json (1.2.0)
+      fog-core
+      multi_json (~> 1.10)
+    fog-openstack (0.3.6)
+      fog-core (>= 1.45, <= 2.1.0)
+      fog-json (>= 1.0)
+      ipaddress (>= 0.8)
+    fog-rackspace (0.1.6)
+      fog-core (>= 1.35)
+      fog-json (>= 1.0)
+      fog-xml (>= 0.1)
+      ipaddress (>= 0.8)
+    fog-scaleway (0.5.0)
+      fog-core (~> 1.42)
+      fog-json (~> 1.0)
+    fog-softlayer (1.1.4)
+      fog-core
+      fog-json
+    fog-xenserver (1.0.0)
+      fog-core
+      fog-xml
+      xmlrpc
+    fog-xml (0.1.3)
+      fog-core
+      nokogiri (>= 1.5.11, < 2.0.0)
+    foodcritic (14.2.0)
+      cucumber-core (>= 1.3, < 4.0)
       erubis
       ffi-yajl (~> 2.0)
       nokogiri (>= 1.5, < 2.0)
       rake
       rufus-lru (~> 1.0)
       treetop (~> 1.4)
+    formatador (0.2.5)
     fuzzyurl (0.9.0)
-    gherkin (5.0.0)
-    git (1.3.0)
+    gcewinpass (1.1.0)
+      google-api-client (~> 0.13)
+    gherkin (5.1.0)
+    git (1.5.0)
+    google-api-client (0.19.8)
+      addressable (~> 2.5, >= 2.5.1)
+      googleauth (>= 0.5, < 0.7.0)
+      httpclient (>= 2.8.1, < 3.0)
+      mime-types (~> 3.0)
+      representable (~> 3.0)
+      retriable (>= 2.0, < 4.0)
+    googleauth (0.6.6)
+      faraday (~> 0.12)
+      jwt (>= 1.4, < 3.0)
+      memoist (~> 0.12)
+      multi_json (~> 1.11)
+      os (>= 0.9, < 2.0)
+      signet (~> 0.7)
     gssapi (1.2.0)
       ffi (>= 1.0.1)
+    guard (2.14.2)
+      formatador (>= 0.2.4)
+      listen (>= 2.7, < 4.0)
+      lumberjack (>= 1.0.12, < 2.0)
+      nenv (~> 0.1)
+      notiffany (~> 0.0)
+      pry (>= 0.9.12)
+      shellany (~> 0.0)
+      thor (>= 0.18.1)
     gyoku (1.3.1)
       builder (>= 2.1.2)
-    hashie (3.5.6)
+    hashie (3.6.0)
     highline (1.7.10)
-    hitimes (1.2.6)
     htmlentities (4.3.4)
+    http (2.2.2)
+      addressable (~> 2.3)
+      http-cookie (~> 1.0)
+      http-form_data (~> 1.0.1)
+      http_parser.rb (~> 0.6.0)
+    http-cookie (1.0.3)
+      domain_name (~> 0.5)
+    http-form_data (1.0.3)
+    http_parser.rb (0.6.0)
     httpclient (2.8.3)
+    i18n (1.1.0)
+      concurrent-ruby (~> 1.0)
+    ice_nine (0.11.2)
     inifile (3.0.0)
     iniparse (1.4.4)
-    inspec (1.47.0)
+    inspec (2.2.112)
       addressable (~> 2.4)
       faraday (>= 0.9.0)
+      faraday_middleware (~> 0.12.2)
       hashie (~> 3.4)
       htmlentities
       json (>= 1.8, < 3.0)
       method_source (~> 0.8)
       mixlib-log
+      multipart-post
       parallel (~> 1.9)
       parslet (~> 1.5)
       pry (~> 0)
-      rainbow (~> 2)
       rspec (~> 3)
       rspec-its (~> 1.2)
-      rubyzip (~> 1.1)
+      rubyzip (~> 1.2, >= 1.2.2)
       semverse
       sslshake (~> 1.2)
-      thor (~> 0.19)
+      thor (~> 0.20)
       tomlrb (~> 1.2)
-      train (~> 0.30)
+      train (~> 1.4, >= 1.4.37)
     ipaddress (0.8.3)
-    iso8601 (0.9.1)
+    iso8601 (0.11.0)
+    jmespath (1.4.0)
     json (2.1.0)
-    kitchen-inspec (0.20.0)
+    jwt (2.1.0)
+    kartograph (0.2.7)
+    kitchen-azurerm (0.14.5)
+      azure_mgmt_network (~> 0.15, >= 0.15.0)
+      azure_mgmt_resources (~> 0.15, >= 0.15.0)
+      inifile (~> 3.0, >= 3.0.0)
+      sshkey (~> 1, >= 1.0.0)
+    kitchen-digitalocean (0.10.1)
+      droplet_kit (~> 2.3)
+      test-kitchen (~> 1.17)
+    kitchen-dokken (2.6.7)
+      docker-api (~> 1.33)
+      lockfile (~> 2.1)
+      test-kitchen (~> 1.15)
+    kitchen-ec2 (2.3.0)
+      aws-sdk (~> 2)
+      excon
+      multi_json
+      retryable (~> 2.0)
+      test-kitchen (~> 1.4, >= 1.4.1)
+    kitchen-google (2.0.0)
+      gcewinpass (~> 1.1)
+      google-api-client (~> 0.19)
+      test-kitchen
+    kitchen-hyperv (0.5.1)
+      test-kitchen (~> 1.4)
+    kitchen-inspec (0.24.0)
       hashie (~> 3.4)
-      inspec (>= 0.34.0, < 2.0.0)
+      inspec (>= 0.34.0, < 3.0.0)
       test-kitchen (~> 1.6)
-    kitchen-vagrant (1.2.1)
+    kitchen-vagrant (1.3.4)
       test-kitchen (~> 1.4)
-    knife-spork (1.7.1)
+    knife-acl (1.0.3)
+    knife-cloud (1.2.1)
+      chef (>= 0.10.10)
+      knife-windows (>= 0.5.14)
+      mixlib-shellout
+    knife-ec2 (0.19.10)
+      fog-aws (>= 1, < 4)
+      knife-windows (~> 1.0)
+    knife-google (3.3.0)
+      gcewinpass (~> 1.1)
+      google-api-client (~> 0.19.8)
+      knife-cloud (~> 1.2.0)
+    knife-opc (0.4.0)
+    knife-push (1.0.3)
+      chef (>= 12.7.2)
+    knife-spork (1.7.2)
       app_conf (>= 0.4.0)
       chef (>= 11.0.0)
       diffy (>= 3.0.1)
       git (>= 1.2.5)
+    knife-tidy (1.2.0)
+    knife-vsphere (2.1.1)
+      chef-vault (>= 2.6.0)
+      filesize (~> 0.1.1)
+      knife-windows (~> 1.0)
+      netaddr (~> 1.5)
+      rbvmomi (~> 1.8)
+    knife-windows (1.9.1)
+      winrm (~> 2.1)
+      winrm-elevated (~> 1.0)
     libyajl2 (1.2.0)
+    listen (3.1.5)
+      rb-fsevent (~> 0.9, >= 0.9.4)
+      rb-inotify (~> 0.9, >= 0.9.7)
+      ruby_dep (~> 1.2)
     little-plugger (1.1.4)
+    lockfile (2.1.3)
     logging (2.2.2)
       little-plugger (~> 1.1)
       multi_json (~> 1.10)
+    logify (0.2.0)
+    lumberjack (1.0.13)
+    memoist (0.16.0)
     method_source (0.9.0)
+    mime-types (3.2.2)
+      mime-types-data (~> 3.2015)
+    mime-types-data (3.2018.0812)
     mini_portile2 (2.3.0)
-    minitar (0.5.4)
-    mixlib-archive (0.4.1)
+    minitar (0.6.1)
+    minitest (5.11.3)
+    mixlib-archive (0.4.16)
       mixlib-log
-    mixlib-authentication (1.4.2)
+    mixlib-authentication (2.1.1)
     mixlib-cli (1.7.0)
-    mixlib-config (2.2.4)
-    mixlib-install (3.8.0)
+    mixlib-config (2.2.13)
+      tomlrb
+    mixlib-install (3.11.5)
       mixlib-shellout
       mixlib-versioning
       thor
-    mixlib-log (1.7.1)
-    mixlib-shellout (2.3.2)
+    mixlib-log (2.0.4)
+    mixlib-shellout (2.4.0)
+    mixlib-shellout (2.4.0-universal-mingw32)
+      win32-process (~> 0.8.2)
+      wmi-lite (~> 1.0)
     mixlib-versioning (1.2.2)
-    molinillo (0.6.4)
-    multi_json (1.12.2)
+    molinillo (0.6.6)
+    ms_rest (0.7.3)
+      concurrent-ruby (~> 1.0)
+      faraday (~> 0.9)
+      timeliness (~> 0.3)
+    ms_rest_azure (0.11.0)
+      concurrent-ruby (~> 1.0)
+      faraday (~> 0.9)
+      faraday-cookie_jar (~> 0.0.6)
+      ms_rest (~> 0.7.2)
+    multi_json (1.13.1)
+    multi_test (0.1.2)
     multipart-post (2.0.0)
+    nenv (0.3.0)
     net-scp (1.2.1)
       net-ssh (>= 2.6.5)
     net-sftp (2.1.2)
@@ -221,65 +533,92 @@ GEM
       net-ssh (>= 2.6.5)
       net-ssh-gateway (>= 1.2.0)
     net-telnet (0.1.1)
-    nio4r (2.1.0)
-    nokogiri (1.8.1)
+    netaddr (1.5.1)
+    nokogiri (1.8.5)
+      mini_portile2 (~> 2.3.0)
+    nokogiri (1.8.5-x64-mingw32)
+      mini_portile2 (~> 2.3.0)
+    nokogiri (1.8.5-x86-mingw32)
       mini_portile2 (~> 2.3.0)
     nori (2.6.0)
-    octokit (4.7.0)
+    notiffany (0.1.1)
+      nenv (~> 0.1)
+      shellany (~> 0.0)
+    octokit (4.12.0)
       sawyer (~> 0.8.0, >= 0.5.3)
-    ohai (13.7.0)
-      chef-config (>= 12.5.0.alpha.1, < 14)
+    ohai (14.5.4)
+      chef-config (>= 12.8, < 15)
       ffi (~> 1.9)
       ffi-yajl (~> 2.2)
       ipaddress
-      mixlib-cli
+      mixlib-cli (>= 1.7.0)
       mixlib-config (~> 2.0)
-      mixlib-log (>= 1.7.1, < 2.0)
+      mixlib-log (~> 2.0, >= 2.0.1)
       mixlib-shellout (~> 2.0)
       plist (~> 3.1)
       systemu (~> 2.6.4)
       wmi-lite (~> 1.0)
+    opscode-pushy-client (2.4.11)
+      chef (>= 12.19, < 15.0)
+      ffi-rzmq
+      ohai (>= 8.23, < 15.0)
+      uuidtools
+    os (1.0.0)
     paint (1.0.1)
-    parallel (1.12.0)
-    parser (2.4.0.2)
-      ast (~> 2.3)
-    parslet (1.8.1)
-    plist (3.3.0)
+    parallel (1.12.1)
+    parser (2.5.1.2)
+      ast (~> 2.4.0)
+    parslet (1.8.2)
+    pastel (0.7.2)
+      equatable (~> 0.5.0)
+      tty-color (~> 0.4.0)
+    plist (3.4.0)
     polyglot (0.3.5)
-    powerpack (0.1.1)
+    powerpack (0.1.2)
     proxifier (1.0.3)
     pry (0.11.3)
       coderay (~> 1.1.0)
       method_source (~> 0.9.0)
-    public_suffix (3.0.1)
-    rack (2.0.3)
-    rainbow (2.2.2)
-      rake
-    rake (12.3.0)
+    pry-byebug (3.6.0)
+      byebug (~> 10.0)
+      pry (~> 0.10)
+    pry-remote (0.1.8)
+      pry (~> 0.9)
+      slop (~> 3.0)
+    pry-stack_explorer (0.4.9.2)
+      binding_of_caller (>= 0.7)
+      pry (>= 0.9.11)
+    public_suffix (3.0.3)
+    r18n-core (3.1.2)
+    r18n-desktop (3.1.2)
+      r18n-core (= 3.1.2)
+    rack (2.0.5)
+    rainbow (3.0.0)
+    rake (12.3.1)
+    rb-fsevent (0.10.3)
+    rb-inotify (0.9.10)
+      ffi (>= 0.5.0, < 2)
+    rb-readline (0.5.5)
+    rbvmomi (1.13.0)
+      builder (~> 3.0)
+      json (>= 1.8)
+      nokogiri (~> 1.5)
+      trollop (~> 2.1)
+    rdoc (6.0.4)
+    rdp-ruby-wmi (0.3.1)
+    representable (3.0.4)
+      declarative (< 0.1.0)
+      declarative-option (< 0.2.0)
+      uber (< 0.2.0)
+    resource_kit (0.1.7)
+      addressable (>= 2.3.6, < 3.0.0)
+    retriable (3.1.2)
     retryable (2.0.4)
-    ridley (5.1.1)
-      addressable
-      buff-config (~> 2.0)
-      buff-extensions (~> 2.0)
-      buff-ignore (~> 1.2)
-      buff-shell_out (~> 1.0)
-      celluloid (~> 0.16.0)
-      celluloid-io (~> 0.16.1)
-      chef-config (>= 12.5.0)
-      erubis
-      faraday (~> 0.9)
-      hashie (>= 2.0.2, < 4.0.0)
-      httpclient (~> 2.7)
-      json (>= 1.7.7)
-      mixlib-authentication (>= 1.3.0)
-      retryable (~> 2.0)
-      semverse (~> 2.0)
-      varia_model (~> 0.6)
     rspec (3.7.0)
       rspec-core (~> 3.7.0)
       rspec-expectations (~> 3.7.0)
       rspec-mocks (~> 3.7.0)
-    rspec-core (3.7.0)
+    rspec-core (3.7.1)
       rspec-support (~> 3.7.0)
     rspec-expectations (3.7.0)
       diff-lcs (>= 1.2.0, < 2.0)
@@ -290,22 +629,24 @@ GEM
     rspec-mocks (3.7.0)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.7.0)
-    rspec-support (3.7.0)
+    rspec-support (3.7.1)
     rspec_junit_formatter (0.2.3)
       builder (< 4)
       rspec-core (>= 2, < 4, != 2.12.0)
-    rubocop (0.51.0)
+    rubocop (0.55.0)
       parallel (~> 1.10)
-      parser (>= 2.3.3.1, < 3.0)
+      parser (>= 2.5)
       powerpack (~> 0.1)
-      rainbow (>= 2.2.2, < 3.0)
+      rainbow (>= 2.2.2, < 4.0)
       ruby-progressbar (~> 1.7)
       unicode-display_width (~> 1.0, >= 1.0.1)
-    ruby-progressbar (1.9.0)
+    ruby-prof (0.17.0)
+    ruby-progressbar (1.10.0)
+    ruby-shadow (2.5.0)
+    ruby_dep (1.5.0)
     rubyntlm (0.6.2)
-    rubyzip (1.2.1)
+    rubyzip (1.2.2)
     rufus-lru (1.1.0)
-    safe_yaml (1.0.4)
     sawyer (0.8.1)
       addressable (>= 2.3.5, < 2.6)
       faraday (~> 0.8, < 1.0)
@@ -316,47 +657,108 @@ GEM
       rspec-its
       specinfra (~> 2.72)
     sfl (2.3)
+    shellany (0.0.1)
+    signet (0.10.0)
+      addressable (~> 2.3)
+      faraday (~> 0.9)
+      jwt (>= 1.5, < 3.0)
+      multi_json (~> 1.10)
+    slop (3.6.0)
     solve (4.0.0)
       molinillo (~> 0.6)
       semverse (>= 1.1, < 3.0)
-    specinfra (2.72.1)
+    specinfra (2.76.2)
       net-scp
-      net-ssh (>= 2.7, < 5.0)
-      net-telnet
+      net-ssh (>= 2.7)
+      net-telnet (= 0.1.1)
       sfl
+    sshkey (1.9.0)
     sslshake (1.2.0)
+    stove (6.0.0)
+      chef-api (~> 0.5)
+      logify (~> 0.2)
+    structured_warnings (0.3.0)
     syslog-logger (1.6.8)
     systemu (2.6.5)
-    test-kitchen (1.19.2)
+    test-kitchen (1.23.2)
       mixlib-install (~> 3.6)
       mixlib-shellout (>= 1.2, < 3.0)
       net-scp (~> 1.1)
       net-ssh (>= 2.9, < 5.0)
       net-ssh-gateway (~> 1.2)
-      safe_yaml (~> 1.0)
-      thor (~> 0.19, < 0.19.2)
+      thor (~> 0.19)
       winrm (~> 2.0)
       winrm-elevated (~> 1.0)
-      winrm-fs (~> 1.1.0)
-    thor (0.19.1)
-    timers (4.0.4)
-      hitimes
-    tomlrb (1.2.6)
-    train (0.31.1)
+      winrm-fs (~> 1.1)
+    thor (0.20.0)
+    thread_safe (0.3.6)
+    timeliness (0.3.8)
+    toml-rb (1.1.2)
+      citrus (~> 3.0, > 3.0)
+    tomlrb (1.2.7)
+    train (1.4.37)
+      aws-sdk (~> 2)
+      azure_graph_rbac (~> 0.16)
+      azure_mgmt_resources (~> 0.15)
       docker-api (~> 1.26)
+      google-api-client (~> 0.19.8)
+      googleauth (~> 0.6.2)
+      inifile
       json (>= 1.8, < 3.0)
       mixlib-shellout (~> 2.0)
       net-scp (~> 1.2)
-      net-ssh (>= 2.9, < 5.0)
+      net-ssh (>= 2.9, < 6.0)
       winrm (~> 2.0)
       winrm-fs (~> 1.0)
-    treetop (1.6.9)
+    treetop (1.6.10)
       polyglot (~> 0.3)
-    unicode-display_width (1.3.0)
+    trollop (2.9.9)
+    tty-color (0.4.3)
+    tty-cursor (0.6.0)
+    tty-spinner (0.8.0)
+      tty-cursor (>= 0.5.0)
+    tzinfo (1.2.5)
+      thread_safe (~> 0.1)
+    uber (0.1.0)
+    ubuntu_ami (0.4.1)
+    unf (0.1.4)
+      unf_ext
+    unf_ext (0.0.7.5)
+    unf_ext (0.0.7.5-x64-mingw32)
+    unf_ext (0.0.7.5-x86-mingw32)
+    unicode-display_width (1.4.0)
     uuidtools (2.1.5)
-    varia_model (0.6.0)
-      buff-extensions (~> 2.0)
-      hashie (>= 2.0.2, < 4.0.0)
+    virtus (1.0.5)
+      axiom-types (~> 0.1)
+      coercible (~> 1.0)
+      descendants_tracker (~> 0.0, >= 0.0.3)
+      equalizer (~> 0.0, >= 0.0.9)
+    win32-api (1.5.3-universal-mingw32)
+    win32-dir (0.5.1)
+      ffi (>= 1.0.0)
+    win32-event (0.6.3)
+      win32-ipc (>= 0.6.0)
+    win32-eventlog (0.6.3)
+      ffi
+    win32-ipc (0.7.0)
+      ffi
+    win32-mmap (0.4.2)
+      ffi
+    win32-mutex (0.4.3)
+      win32-ipc (>= 0.6.0)
+    win32-process (0.8.3)
+      ffi (>= 1.0.0)
+    win32-service (1.0.1)
+      ffi
+      ffi-win32-extensions
+    win32-taskscheduler (1.0.10)
+      ffi
+      structured_warnings
+    windows-api (0.4.4)
+      win32-api (>= 1.4.5)
+    windows-pr (1.2.6)
+      win32-api (>= 1.4.5)
+      windows-api (>= 0.4.0)
     winrm (2.2.3)
       builder (>= 2.1.2)
       erubis (~> 2.7)
@@ -369,32 +771,99 @@ GEM
     winrm-elevated (1.1.0)
       winrm (~> 2.0)
       winrm-fs (~> 1.0)
-    winrm-fs (1.1.1)
+    winrm-fs (1.3.0)
       erubis (~> 2.7)
       logging (>= 1.6.1, < 3.0)
       rubyzip (~> 1.1)
       winrm (~> 2.0)
     wmi-lite (1.0.0)
+    xmlrpc (0.3.0)
+    yard (0.9.16)
 
 PLATFORMS
   ruby
+  x64-mingw32
+  x86-mingw32
 
 DEPENDENCIES
-  berkshelf
-  chef-dk (= 2.4.17)
-  chef-provisioning
-  chef-vault
-  chefspec
-  fauxhai
-  foodcritic
-  inspec
-  kitchen-inspec
-  kitchen-vagrant
+  appbundler
+  artifactory
+  berkshelf (>= 7.0.5)
+  bundler
+  chef (= 14.5.33)
+  chef-apply
+  chef-dk
+  chef-provisioning (>= 2.7.1)
+  chef-provisioning-aws (>= 3.0.2)
+  chef-provisioning-fog (>= 0.26.1)
+  chef-sugar
+  chef-vault (>= 3.4.1)
+  cheffish (>= 14.0.1)
+  chefspec (>= 7.3.0)
+  chefstyle
+  cookstyle (>= 2.0.0)
+  cucumber
+  dco
+  dep-selector-libgecode
+  dep_selector
+  fauxhai (>= 6.5.0)
+  ffi-libarchive
+  ffi-rzmq-core
+  foodcritic (>= 12.1)
+  guard
+  inspec (>= 2.2.55)
+  kitchen-azurerm (>= 0.14)
+  kitchen-digitalocean (>= 0.10.0)
+  kitchen-dokken (>= 2.6.7)
+  kitchen-ec2 (>= 2.2.2)
+  kitchen-google (>= 1.5.0)
+  kitchen-hyperv (>= 0.5.1)
+  kitchen-inspec (>= 0.23.1)
+  kitchen-vagrant (>= 1.3.2)
+  knife-acl (>= 1.0.3)
+  knife-ec2 (>= 0.19.10)
+  knife-google (>= 3.3.0)
+  knife-opc (>= 0.4.0)
+  knife-push
   knife-spork
-  ohai
+  knife-tidy (>= 1.2.0)
+  knife-vsphere (>= 2.1.1)
+  knife-windows (>= 1.9.1)
+  listen
+  mixlib-archive (>= 0.4.16)
+  mixlib-install
+  mixlib-versioning
+  net-ssh (>= 4.2.0)
+  nokogiri
+  ohai (>= 14.0.29)
+  opscode-pushy-client (>= 2.4.11)
   pry
+  pry-byebug
+  pry-remote
+  pry-stack_explorer
+  rake
+  rb-readline
+  rdoc
+  rdp-ruby-wmi
+  rspec-core (~> 3.0)
+  rspec-expectations (~> 3.0)
+  rspec-mocks (~> 3.0)
   rubocop
-  test-kitchen
+  ruby-prof
+  ruby-shadow
+  stove
+  test-kitchen (>= 1.23.0)
+  win32-api
+  win32-dir
+  win32-event
+  win32-mutex
+  win32-process (~> 0.8.2)
+  win32-service
+  windows-api
+  windows-pr
+  winrm-elevated
+  winrm-fs
+  yard
 
 BUNDLED WITH
-   1.14.6
+   1.16.5
diff --git a/pkgs/development/tools/chefdk/default.nix b/pkgs/development/tools/chefdk/default.nix
index 1d81d469eb29..329830d6cb4f 100644
--- a/pkgs/development/tools/chefdk/default.nix
+++ b/pkgs/development/tools/chefdk/default.nix
@@ -1,14 +1,15 @@
-{ lib, bundlerEnv, ruby_2_4, perl, autoconf }:
+{ lib, bundlerApp, ruby_2_5, perl, autoconf }:
 
-bundlerEnv {
+bundlerApp {
   # Last updated via:
   # nix-shell -p bundix -p gcc -p libxml2 -p zlib --run "bundix -mdl"
-  name = "chefdk-2.4.17";
+  pname = "chef-dk";
 
-  ruby = ruby_2_4;
+  ruby = ruby_2_5;
   gemdir = ./.;
 
-  buildInputs = [ perl autoconf ];
+  # buildInputs = [ perl autoconf ];
+  exes = ["chef"];
 
   meta = with lib; {
     description = "A streamlined development and deployment workflow for Chef platform";
diff --git a/pkgs/development/tools/chefdk/gemset.nix b/pkgs/development/tools/chefdk/gemset.nix
index d4e97deea8dc..e1e13ca1ac88 100644
--- a/pkgs/development/tools/chefdk/gemset.nix
+++ b/pkgs/development/tools/chefdk/gemset.nix
@@ -1,4 +1,13 @@
 {
+  activesupport = {
+    dependencies = ["concurrent-ruby" "i18n" "minitest" "tzinfo"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ziy6xk31k4fs115cdkba1ys4i8nzcyri7a2jig7nx7k5h7li6l2";
+      type = "gem";
+    };
+    version = "5.2.1";
+  };
   addressable = {
     dependencies = ["public_suffix"];
     source = {
@@ -16,819 +25,1720 @@
     };
     version = "0.4.2";
   };
-  ast = {
+  appbundler = {
+    dependencies = ["mixlib-cli" "mixlib-shellout"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0pp82blr5fakdk27d1d21xq9zchzb6vmyb1zcsl520s3ygvprn8m";
+      sha256 = "1yrnq0xvcw3wk5199lq9hvlacbq647882zv5z6mq282hvfy4vzfq";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "0.11.6";
   };
-  backports = {
+  artifactory = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1agsk23kfr194s690jnrpijh9pf3hq4a9yy66j1wzzj2x19ss9y0";
+      sha256 = "1r54f59kbf5rxjxylgi5r72d7r16r5whn8hwlqrvpqpwschrix55";
       type = "gem";
     };
-    version = "3.10.3";
+    version = "2.8.2";
   };
-  berkshelf = {
-    dependencies = ["buff-config" "buff-extensions" "chef" "cleanroom" "concurrent-ruby" "faraday" "httpclient" "minitar" "mixlib-archive" "mixlib-shellout" "octokit" "retryable" "ridley" "solve" "thor"];
+  ast = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "03rwq5njxh3d3fcr3ap0wivqlavfcm1ywxj50m4arfndsdvvjih1";
+      sha256 = "184ssy3w93nkajlz2c70ifm79jp3j737294kbc5fjw69v1w0n9x7";
       type = "gem";
     };
-    version = "6.3.1";
+    version = "2.4.0";
   };
-  buff-config = {
-    dependencies = ["buff-extensions" "varia_model"];
+  aws-sdk = {
+    dependencies = ["aws-sdk-resources"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06zx175sww4grk1rwyn1g3b1j2y324jf1506wl4xx96iss8spa4r";
+      sha256 = "18s8x6s8zx5n3a4i9igb7j9ald0w409kicr62bbaipcqmdcy5y0r";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.11.144";
   };
-  buff-extensions = {
+  aws-sdk-core = {
+    dependencies = ["aws-sigv4" "jmespath"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1qjyx97b9gavrk1r77bif1wv7z2mwlqy0v42q0vb7jd609n7vgcg";
+      sha256 = "0hgikfllzy3p4cs7d14s87ncv2kfq08vq0siw5213w91b2j53rzy";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.11.144";
   };
-  buff-ignore = {
+  aws-sdk-resources = {
+    dependencies = ["aws-sdk-core"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1vn0jh4l8np1xlyvsrrhlzhapcwvrjfni92jmg1an5qdw1qlgxmh";
+      sha256 = "1d9gqhn9xrzxc3j05widyg9hbjslbz86y9b0fflfp0nm9w8x0xw0";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "2.11.144";
   };
-  buff-ruby_engine = {
+  aws-sigv4 = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1njpndvhvq7idfrwfw3p0hs5ch6nygwscjmksh23dz49dsirk7a9";
+      sha256 = "1hzndv113i6bgy2n72i5l3mwn8vjnb6hhjxfkpn9mm2p5ra77yk7";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.0.3";
   };
-  buff-shell_out = {
-    dependencies = ["buff-ruby_engine"];
+  axiom-types = {
+    dependencies = ["descendants_tracker" "ice_nine" "thread_safe"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0zg1li17759whsi2yhb08wvbbqn5cy6i5v51384yjk2a29vs9lck";
+      sha256 = "10q3k04pll041mkgy0m5fn2b1lazm6ly1drdbcczl5p57lzi3zy1";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "0.1.1";
   };
-  builder = {
+  azure_graph_rbac = {
+    dependencies = ["ms_rest_azure"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0qibi5s67lpdv1wgcj66wcymcr04q6j4mzws6a479n0mlrmh5wr1";
+      sha256 = "0zq4zlqn350lhpggvd51ir07q1cv747gsrrgdmzs1wazy9hzrggd";
       type = "gem";
     };
-    version = "3.2.3";
+    version = "0.17.0";
   };
-  celluloid = {
-    dependencies = ["timers"];
+  azure_mgmt_network = {
+    dependencies = ["ms_rest_azure"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "044xk0y7i1xjafzv7blzj5r56s7zr8nzb619arkrl390mf19jxv3";
+      sha256 = "1j2m2ksqpgx73v01b757dwk0q86h6gz4x2vb6yyy2pwibf084y1p";
       type = "gem";
     };
-    version = "0.16.0";
+    version = "0.17.3";
   };
-  celluloid-io = {
-    dependencies = ["celluloid" "nio4r"];
+  azure_mgmt_resources = {
+    dependencies = ["ms_rest_azure"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1l1x0p6daa5vskywrvaxdlanwib3k5pps16axwyy4p8d49pn9rnx";
+      sha256 = "0nnp2a0v7fdqlm0n83clwp9czfl30cz799cni6d8qs30y7g5vh2x";
       type = "gem";
     };
-    version = "0.16.2";
+    version = "0.17.1";
   };
-  chef = {
-    dependencies = ["addressable" "chef-config" "chef-zero" "diff-lcs" "erubis" "ffi-yajl" "highline" "iniparse" "iso8601" "mixlib-archive" "mixlib-authentication" "mixlib-cli" "mixlib-log" "mixlib-shellout" "net-sftp" "net-ssh" "net-ssh-multi" "ohai" "plist" "proxifier" "rspec-core" "rspec-expectations" "rspec-mocks" "rspec_junit_formatter" "serverspec" "specinfra" "syslog-logger" "uuidtools"];
+  backports = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1whvkx1a3877vnpv6q84bp9sb4aq5p5hgv9frln90l61f5nrx1gb";
+      sha256 = "1hshjxww2h7s0dk57njrygq4zpp0nlqrjfya7zwm27iq3rhc3y8g";
       type = "gem";
     };
-    version = "13.6.4";
+    version = "3.11.4";
   };
-  chef-config = {
-    dependencies = ["addressable" "fuzzyurl" "mixlib-config" "mixlib-shellout"];
+  berkshelf = {
+    dependencies = ["chef" "chef-config" "cleanroom" "concurrent-ruby" "minitar" "mixlib-archive" "mixlib-config" "mixlib-shellout" "octokit" "retryable" "solve" "thor"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0r5bd2901bwcr8zffhvri1ypkqfmqinbg78aj0xnndg6lkbr9rd5";
+      sha256 = "10fxmk80zfv2l9f4qhw8amzvimzgidncnz1df98j340fc3vvn1ma";
       type = "gem";
     };
-    version = "13.6.4";
+    version = "7.0.6";
   };
-  chef-dk = {
-    dependencies = ["addressable" "chef" "chef-provisioning" "cookbook-omnifetch" "diff-lcs" "ffi-yajl" "minitar" "mixlib-cli" "mixlib-shellout" "paint" "solve"];
+  binding_of_caller = {
+    dependencies = ["debug_inspector"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0zqbwkad61rn4wli6z8a7l7glfnnrhbg474vfshvr0k1sicy8z2d";
+      sha256 = "05syqlks7463zsy1jdfbbdravdhj9hpj5pv2m74blqpv8bq4vv5g";
       type = "gem";
     };
-    version = "2.4.17";
+    version = "0.8.0";
   };
-  chef-provisioning = {
-    dependencies = ["cheffish" "inifile" "mixlib-install" "net-scp" "net-ssh" "net-ssh-gateway" "winrm" "winrm-elevated" "winrm-fs"];
+  builder = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0mxax73kblcbsz5bzqc655igbjwqjpl5f7vz478afr6amh3lsxsw";
+      sha256 = "0qibi5s67lpdv1wgcj66wcymcr04q6j4mzws6a479n0mlrmh5wr1";
       type = "gem";
     };
-    version = "2.6.0";
+    version = "3.2.3";
   };
-  chef-vault = {
+  byebug = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0ks248hqd3s9w0nq8pnpp6and3522b128f2avg63cx5gq6889hwh";
+      sha256 = "10znc1hjv8n686hhpl08f3m2g6h08a4b83nxblqwy2kqamkxcqf8";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "10.0.2";
   };
-  chef-zero = {
-    dependencies = ["ffi-yajl" "hashie" "mixlib-log" "rack" "uuidtools"];
+  chef = {
+    dependencies = ["addressable" "chef-config" "chef-zero" "diff-lcs" "erubis" "ffi" "ffi-yajl" "highline" "iniparse" "iso8601" "mixlib-archive" "mixlib-authentication" "mixlib-cli" "mixlib-log" "mixlib-shellout" "net-sftp" "net-ssh" "net-ssh-multi" "ohai" "plist" "proxifier" "rspec-core" "rspec-expectations" "rspec-mocks" "rspec_junit_formatter" "serverspec" "specinfra" "syslog-logger" "uuidtools"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1nzmc0fzi73k692j09zipm3gqx1fkrw4r4r4g2b3i1zvasaxbi7x";
+      sha256 = "04askwr69497l1ahaz9qd96d5a95n34yfxj6lws3gvl0mkrnbd5c";
       type = "gem";
     };
-    version = "13.1.0";
+    version = "14.5.33";
   };
-  cheffish = {
-    dependencies = ["chef-zero" "net-ssh"];
+  chef-api = {
+    dependencies = ["logify" "mime-types"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0mpyf9bhnxil5mwy8cffcfl5l9alxhdnjzsmpzcdwihbz401qrn3";
+      sha256 = "1dm9f10hnbg62dn2n4x9v7amj3hrf22bby14dp8wyiv7fp65m6gr";
       type = "gem";
     };
-    version = "13.1.0";
+    version = "0.8.0";
   };
-  chefspec = {
-    dependencies = ["chef" "fauxhai" "rspec"];
+  chef-apply = {
+    dependencies = ["chef" "chef-dk" "chef-telemetry" "mixlib-cli" "mixlib-config" "mixlib-install" "mixlib-log" "pastel" "r18n-desktop" "toml-rb" "train" "tty-spinner"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0zpycdwp18k6nkgyx7l3ndhyaby1v4bfqh9by6ld2fbksnx29p6k";
+      sha256 = "047vr9hw6lghn7ssjbv68xhgqyf1g6rnk3vrb76aw12hs16bl31p";
       type = "gem";
     };
-    version = "7.1.1";
+    version = "0.1.21";
   };
-  cleanroom = {
+  chef-config = {
+    dependencies = ["addressable" "fuzzyurl" "mixlib-config" "mixlib-shellout" "tomlrb"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1r6qa4b248jasv34vh7rw91pm61gzf8g5dvwx2gxrshjs7vbhfml";
+      sha256 = "13skjds9r5w17g6lx30wxz11m9z4cvb5mw46vh0cb4ai90n7lf1l";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "14.5.33";
   };
-  coderay = {
+  chef-dk = {
+    dependencies = ["addressable" "chef" "chef-provisioning" "cookbook-omnifetch" "diff-lcs" "ffi-yajl" "minitar" "mixlib-cli" "mixlib-shellout" "paint" "solve"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "15vav4bhcc2x3jmi3izb11l4d9f3xv8hp2fszb7iqmpsccv1pz4y";
+      sha256 = "182w8bwaqqv0m7z1ilqkik5sdl8jg7drsnq09ym57j75173jc8pa";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "3.3.23";
   };
-  concurrent-ruby = {
+  chef-provisioning = {
+    dependencies = ["cheffish" "inifile" "mixlib-install" "net-scp" "net-ssh" "net-ssh-gateway" "winrm" "winrm-elevated" "winrm-fs"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "183lszf5gx84kcpb779v6a2y0mx9sssy8dgppng1z9a505nj1qcf";
+      sha256 = "0hyi07mip9mibdn86pa1dxfk2s77pfa4gij869873g2ryd2w4r32";
       type = "gem";
     };
-    version = "1.0.5";
+    version = "2.7.2";
   };
-  cookbook-omnifetch = {
-    dependencies = ["mixlib-archive"];
+  chef-provisioning-aws = {
+    dependencies = ["aws-sdk" "chef-provisioning" "retryable" "ubuntu_ami"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0dm93zjr2a9pappkncnw4hlrn7dl9vwmrx5xly4128rnzbcgn41p";
+      sha256 = "1laybgr763s63wfb3xwdxcbv4fq92hffhyaizy7k37x49w5hkih0";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "3.0.6";
   };
-  cucumber-core = {
-    dependencies = ["backports" "cucumber-tag_expressions" "gherkin"];
+  chef-provisioning-fog = {
+    dependencies = ["chef-provisioning" "cheffish" "fog-digitalocean" "fog-joyent" "fog-openstack" "fog-rackspace" "fog-scaleway" "fog-softlayer" "fog-xenserver" "retryable" "winrm-elevated"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06lip8ds4lw3wyjwsjv1laimk5kz39vsmvv9if7hiq9v611kd3sn";
+      sha256 = "0bkqy9p5vrrc6f6pd1k7qkkp6p65imkianrdmyi9mh1my8qgd34y";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "0.26.1";
   };
-  cucumber-tag_expressions = {
+  chef-sugar = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0cvmbljybws0qzjs1l67fvr9gqr005l8jk1ni5gcsis9pfmqh3vc";
+      sha256 = "1dv6n7js7iw4xsj7z8lqvpg5bi37sgi9ipvjdh6mrv8qgxgryiqx";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "4.1.0";
   };
-  diff-lcs = {
+  chef-telemetry = {
+    dependencies = ["chef-config" "concurrent-ruby" "ffi-yajl" "http"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "18w22bjz424gzafv6nzv98h0aqkwz3d9xhm7cbr1wfbyas8zayza";
+      sha256 = "07f7ldzcxka2vzxcax4kzgq5q79x1gxrh4p5ha0gadvr11pdlspc";
       type = "gem";
     };
-    version = "1.3";
+    version = "0.1.0";
   };
-  diffy = {
+  chef-vault = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "015nn9zaciqj43mfpjlw619r5dvnfkrjcka8nsa6j260v6qya941";
+      sha256 = "1n8zkgn4x1n3qz7sqhr27wg07grqmy4vz500phvpac0p5h2zlbj7";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.4.2";
   };
-  docker-api = {
-    dependencies = ["excon" "multi_json"];
+  chef-zero = {
+    dependencies = ["ffi-yajl" "hashie" "mixlib-log" "rack" "uuidtools"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "09wsm6ims9gndfkh1ndhq3mps581g0slmvlvcdmsjfjb3qgm6fj5";
+      sha256 = "1dyhynsb4jq78x1rzcglxflzln49535zgh4mclvwg6mw2pkpl6jb";
       type = "gem";
     };
-    version = "1.34.0";
+    version = "14.0.6";
   };
-  erubis = {
+  cheffish = {
+    dependencies = ["chef-zero" "net-ssh"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
+      sha256 = "13p993pi9bqvaksmk2v91bqzld4rhdxhgbblqb7l7z26jalns880";
       type = "gem";
     };
-    version = "2.7.0";
+    version = "14.0.1";
   };
-  excon = {
+  chefspec = {
+    dependencies = ["chef" "fauxhai" "rspec"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0mnc9lqlzwqj5ayp0lh7impisqm55mdg3mw5q4gi9yjic5sidc40";
+      sha256 = "1743kn9hg7884vrn60xbhfq4lzvz3f3yid1i4f39b9664j80qvn1";
       type = "gem";
     };
-    version = "0.59.0";
+    version = "7.3.2";
   };
-  faraday = {
-    dependencies = ["multipart-post"];
+  chefstyle = {
+    dependencies = ["rubocop"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1gyqsj7vlqynwvivf9485zwmcj04v1z7gq362z0b8zw2zf4ag0hw";
+      sha256 = "07r68q72arsp40b7y9mgm16hhinhhzblb34ys21pl6y8x1z00ci0";
       type = "gem";
     };
-    version = "0.13.1";
+    version = "0.10.0";
   };
-  fauxhai = {
-    dependencies = ["net-ssh"];
+  citrus = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0145yfn48qh64wbr55lzs1xjd6fi0z9000ix1z086dziks508c2v";
+      sha256 = "0l7nhk3gkm1hdchkzzhg2f70m47pc0afxfpl6mkiibc9qcpl3hjf";
       type = "gem";
     };
-    version = "5.5.0";
+    version = "3.0.2";
   };
-  ffi = {
+  cleanroom = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "034f52xf7zcqgbvwbl20jwdyjwznvqnwpbaps9nk18v9lgb1dpx0";
+      sha256 = "1r6qa4b248jasv34vh7rw91pm61gzf8g5dvwx2gxrshjs7vbhfml";
       type = "gem";
     };
-    version = "1.9.18";
+    version = "1.0.0";
   };
-  ffi-yajl = {
-    dependencies = ["libyajl2"];
+  coderay = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0mv7h8bjzgv96kpbmgkmg43rwy96w54kg39vldcdwym6kpqyfgr5";
+      sha256 = "15vav4bhcc2x3jmi3izb11l4d9f3xv8hp2fszb7iqmpsccv1pz4y";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "1.1.2";
   };
-  foodcritic = {
-    dependencies = ["cucumber-core" "erubis" "ffi-yajl" "nokogiri" "rake" "rufus-lru" "treetop"];
+  coercible = {
+    dependencies = ["descendants_tracker"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0snnfv95zwv3rc9ilkzvw1pjch8cykkxq5q42ckx9zr9yd4bzmhz";
+      sha256 = "1p5azydlsz0nkxmcq0i1gzmcfq02lgxc4as7wmf47j1c6ljav0ah";
       type = "gem";
     };
-    version = "12.2.1";
+    version = "1.0.0";
   };
-  fuzzyurl = {
+  concurrent-ruby = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "03qchs33vfwbsv5awxg3acfmlcrf5xbhnbrc83fdpamwya0glbjl";
+      sha256 = "183lszf5gx84kcpb779v6a2y0mx9sssy8dgppng1z9a505nj1qcf";
       type = "gem";
     };
-    version = "0.9.0";
+    version = "1.0.5";
   };
-  gherkin = {
+  cookbook-omnifetch = {
+    dependencies = ["mixlib-archive"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0arfhyjcsf5bv1anj4ysqhgl621nwl9qfcs7gg20y3sapcjwl2y7";
+      sha256 = "0dm93zjr2a9pappkncnw4hlrn7dl9vwmrx5xly4128rnzbcgn41p";
       type = "gem";
     };
-    version = "5.0.0";
+    version = "0.8.0";
   };
-  git = {
+  cookstyle = {
+    dependencies = ["rubocop"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1waikaggw7a1d24nw0sh8fd419gbf7awh000qhsf411valycj6q3";
+      sha256 = "0crv8w4ggrfcw7jvb1zh8q5zrs94qisriphfiw78f2vbj95hp86y";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "3.0.0";
   };
-  gssapi = {
-    dependencies = ["ffi"];
+  cucumber = {
+    dependencies = ["builder" "cucumber-core" "cucumber-expressions" "cucumber-wire" "diff-lcs" "gherkin" "multi_json" "multi_test"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0j93nsf9j57p7x4aafalvjg8hia2mmqv3aky7fmw2ck5yci343ix";
+      sha256 = "1s2brssrpal8hyhcgg974x3xyhpmvpwps5ypd9p8w2lg01l1pp3j";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "3.1.2";
   };
-  gyoku = {
-    dependencies = ["builder"];
+  cucumber-core = {
+    dependencies = ["backports" "cucumber-tag_expressions" "gherkin"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1wn0sl14396g5lyvp8sjmcb1hw9rbyi89gxng91r7w4df4jwiidh";
+      sha256 = "1iavlh8hqj9lwljbpkw06259gdicbr1bdb6pbj5yy3n8szgr8k3c";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "3.2.1";
   };
-  hashie = {
+  cucumber-expressions = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "120mkd2hkwhcfj7avi1dphb0lm7wx364d1cjm9yr4fibqpvsgqi7";
+      sha256 = "0zwmv6hznyz9vk81f5dhwcr9jhxx2vmbk8yyazayvllvhy0fkpdw";
       type = "gem";
     };
-    version = "3.5.6";
+    version = "6.0.1";
   };
-  highline = {
+  cucumber-tag_expressions = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "01ib7jp85xjc4gh4jg0wyzllm46hwv8p0w1m4c75pbgi41fps50y";
+      sha256 = "0cvmbljybws0qzjs1l67fvr9gqr005l8jk1ni5gcsis9pfmqh3vc";
       type = "gem";
     };
-    version = "1.7.10";
+    version = "1.1.1";
   };
-  hitimes = {
+  cucumber-wire = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06222h9236jw9jgmdlpi0q7psac1shvxqxqx905qkvabmxdxlfar";
+      sha256 = "09ymvqb0sbw2if1nxg8rcj33sf0va88ancq5nmp8g01dfwzwma2f";
       type = "gem";
     };
-    version = "1.2.6";
+    version = "0.0.1";
   };
-  htmlentities = {
+  dco = {
+    dependencies = ["git" "thor"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
+      sha256 = "1k78f42afm44sx6a803wiyq2sjzwfvhjxigg6xdrf4xjnqklrrlq";
       type = "gem";
     };
-    version = "4.3.4";
+    version = "1.0.1";
   };
-  httpclient = {
+  debug_inspector = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "19mxmvghp7ki3klsxwrlwr431li7hm1lczhhj8z4qihl2acy8l99";
+      sha256 = "0vxr0xa1mfbkfcrn71n7c4f2dj7la5hvphn904vh20j3x4j5lrx0";
       type = "gem";
     };
-    version = "2.8.3";
+    version = "0.0.3";
   };
-  inifile = {
+  declarative = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1c5zmk7ia63yw5l2k14qhfdydxwi1sah1ppjdiicr4zcalvfn0xi";
+      sha256 = "0642xvwzzbgi3kp1bg467wma4g3xqrrn0sk369hjam7w579gnv5j";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "0.0.10";
   };
-  iniparse = {
+  declarative-option = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1xbik6838gfh5yq9ahh1m7dzszxlk0g7x5lvhb8amk60mafkrgws";
+      sha256 = "1g4ibxq566f1frnhdymzi9hxxcm4g2gw4n21mpjk2mhwym4q6l0p";
       type = "gem";
     };
-    version = "1.4.4";
+    version = "0.1.0";
   };
-  inspec = {
-    dependencies = ["addressable" "faraday" "hashie" "htmlentities" "json" "method_source" "mixlib-log" "parallel" "parslet" "pry" "rainbow" "rspec" "rspec-its" "rubyzip" "semverse" "sslshake" "thor" "tomlrb" "train"];
+  dep-selector-libgecode = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0yvmqdhpag7v6m9z1mcwqj6y1rnrx6hbqws0lhh1zp4xky3w7fn4";
+      sha256 = "1nff0nai8h8786xix92f3k5wjb51gqd9gkibmah2bvrcwyn9qiw5";
       type = "gem";
     };
-    version = "1.47.0";
+    version = "1.3.1";
   };
-  ipaddress = {
+  dep_selector = {
+    dependencies = ["dep-selector-libgecode" "ffi"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1x86s0s11w202j6ka40jbmywkrx8fhq8xiy8mwvnkhllj57hqr45";
+      sha256 = "1fkh56srml6346rg4h0zssbgx3bjx1vhgv71y9rhw1iqb6p05dqg";
       type = "gem";
     };
-    version = "0.8.3";
+    version = "1.0.6";
   };
-  iso8601 = {
+  descendants_tracker = {
+    dependencies = ["thread_safe"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0diaqrf9lxmjamasydmd8mbc9p1lh01mb2d9y66kd1mmi7ml85yp";
+      sha256 = "15q8g3fcqyb41qixn6cky0k3p86291y7xsh1jfd851dvrza1vi79";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.0.4";
   };
-  json = {
+  diff-lcs = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "01v6jjpvh3gnq6sgllpfqahlgxzj50ailwhj9b3cd20hi2dx0vxp";
+      sha256 = "18w22bjz424gzafv6nzv98h0aqkwz3d9xhm7cbr1wfbyas8zayza";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "1.3";
   };
-  kitchen-inspec = {
-    dependencies = ["hashie" "inspec" "test-kitchen"];
+  diffy = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0giqlpwhc7d91245pa9wkjad6ag6wd0q1757kwxmpgz4rh59xwnz";
+      sha256 = "119imrkn01agwhx5raxhknsi331y5i4yda7r0ws0an6905ximzjg";
       type = "gem";
     };
-    version = "0.20.0";
+    version = "3.2.1";
   };
-  kitchen-vagrant = {
-    dependencies = ["test-kitchen"];
+  docker-api = {
+    dependencies = ["excon" "multi_json"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0nd09fwk6ncb6rflhl8pwfnq8iyhfzrfqdx4pyhjqq18n5pp3nk6";
+      sha256 = "04dkbg7x2m4102dnwil2v688gblxh1skh374nkzksn18jjrivkdp";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.34.2";
   };
-  knife-spork = {
-    dependencies = ["app_conf" "chef" "diffy" "git"];
+  domain_name = {
+    dependencies = ["unf"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0h9ifjwlqhav04j40psmz22vdz1s3xvq35kzqyc22ir3w6s9nrlj";
+      sha256 = "0abdlwb64ns7ssmiqhdwgl27ly40x2l27l8hs8hn0z4kb3zd2x3v";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "0.5.20180417";
   };
-  libyajl2 = {
+  droplet_kit = {
+    dependencies = ["activesupport" "faraday" "kartograph" "resource_kit" "virtus"];
     source = {
-      sha256 = "0n5j0p8dxf9xzb9n4bkdr8w0a8gg3jzrn9indri3n0fv90gcs5qi";
+      remotes = ["https://rubygems.org"];
+      sha256 = "1b07n26njmlyz6glj4cz2w283brz0xc1g0mm21r299mgyy06jc0h";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "2.5.0";
   };
-  little-plugger = {
+  equalizer = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1frilv82dyxnlg8k1jhrvyd73l6k17mxc5vwxx080r4x1p04gwym";
+      sha256 = "1kjmx3fygx8njxfrwcmn7clfhjhb6bvv3scy2lyyi0wqyi3brra4";
       type = "gem";
     };
-    version = "1.1.4";
+    version = "0.0.11";
   };
-  logging = {
-    dependencies = ["little-plugger" "multi_json"];
+  equatable = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06j6iaj89h9jhkx1x3hlswqrfnqds8br05xb1qra69dpvbdmjcwn";
+      sha256 = "1sjm9zjakyixyvsqziikdrsqfzis6j3fq23crgjkp6fwkfgndj7x";
       type = "gem";
     };
-    version = "2.2.2";
+    version = "0.5.0";
   };
-  method_source = {
+  erubis = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0xqj21j3vfq4ldia6i2akhn2qd84m0iqcnsl49kfpq3xk6x0dzgn";
+      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
       type = "gem";
     };
-    version = "0.9.0";
+    version = "2.7.0";
   };
-  mini_portile2 = {
+  excon = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "13d32jjadpjj6d2wdhkfpsmy68zjx90p49bgf8f7nkpz86r1fr11";
+      sha256 = "15l9w0938c19nxmrp09n75qpmm64k12xj69h47yvxzcxcpbgnkb2";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "0.62.0";
   };
-  minitar = {
+  faraday = {
+    dependencies = ["multipart-post"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1vpdjfmdq1yc4i620frfp9af02ia435dnpj8ybsd7dc3rypkvbka";
+      sha256 = "16hwxc8v0z6gkanckjhx0ffgqmzpc4ywz4dfhxpjlz2mbz8d5m52";
       type = "gem";
     };
-    version = "0.5.4";
+    version = "0.15.3";
   };
-  mixlib-archive = {
-    dependencies = ["mixlib-log"];
+  faraday-cookie_jar = {
+    dependencies = ["faraday" "http-cookie"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1b56iprv8cdhxjpzb8ck0mc54cl0kmyzlkn6bzzdqws4gxvdf6gk";
+      sha256 = "1di4gx6446a6zdkrpj679m5k515i53wvb4yxcsqvy8d8zacxiiv6";
       type = "gem";
     };
-    version = "0.4.1";
+    version = "0.0.6";
   };
-  mixlib-authentication = {
+  faraday_middleware = {
+    dependencies = ["faraday"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1lh8vrkq2nnf0rx69mlyiqkx664baxbp32imb7l517lbcw5xspgb";
+      sha256 = "1p7icfl28nvl8qqdsngryz1snqic9l8x6bk0dxd7ygn230y0k41d";
       type = "gem";
     };
-    version = "1.4.2";
+    version = "0.12.2";
   };
-  mixlib-cli = {
+  fauxhai = {
+    dependencies = ["net-ssh"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0647msh7kp7lzyf6m72g6snpirvhimjm22qb8xgv9pdhbcrmcccp";
+      sha256 = "01dv9b42fn33rqgyldlxsvlf933knflfqhjx4z12ixxjikk30a5p";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "6.7.0";
   };
-  mixlib-config = {
+  ffi = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0s2ag6jz59r1gn8rbhf5c1g2mpbkc5jmz2fxh3n7hzv80dfzk42w";
+      sha256 = "0jpm2dis1j7zvvy3lg7axz9jml316zrn7s0j59vyq3qr127z0m7q";
       type = "gem";
     };
-    version = "2.2.4";
+    version = "1.9.25";
   };
-  mixlib-install = {
-    dependencies = ["mixlib-shellout" "mixlib-versioning" "thor"];
+  ffi-libarchive = {
+    dependencies = ["ffi"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0rsi3f3rcg3vky3biy59rvllk3wvx8xnyfch0d4h74r6sxcgbf79";
+      sha256 = "0fipyq153kdnpg9jcc0n80fishzpbbqihgdh8993n654p5av61p6";
       type = "gem";
     };
-    version = "3.8.0";
+    version = "0.4.2";
   };
-  mixlib-log = {
+  ffi-rzmq = {
+    dependencies = ["ffi-rzmq-core"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "14sknyi9r7rg28m21c8ixzyndhbmi0d6vk02y4hf42dd60hmdbgp";
+      sha256 = "00g5qpiw78xk2dznv5y5p65rv4nnv4da2apv7znxmphniqa2j40i";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "2.0.6";
   };
-  mixlib-shellout = {
+  ffi-rzmq-core = {
+    dependencies = ["ffi"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1aszrg8b6nrsb3avdm2x04f2n0xx81rdip0waxibkqpslcmb8zx5";
+      sha256 = "1rmf3vxpsd7r0h437s40v1m61gkvxyxbq1xp1xyadhyv0j9mqg65";
       type = "gem";
     };
-    version = "2.3.2";
+    version = "1.0.6";
   };
-  mixlib-versioning = {
+  ffi-win32-extensions = {
+    dependencies = ["ffi"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "04ayjzsqqgi0ax8c657wwnmclxh53jvn82mnsf7jb2h7fzlb59v3";
+      sha256 = "1ywkkbr3bpi2ais2jr8yrsqwwrm48jg262anmdkcb9if95vajx7l";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.0.3";
   };
-  molinillo = {
+  ffi-yajl = {
+    dependencies = ["libyajl2"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0hiy8qvk7hsy5bl5x5b19zf3v3qbmcpa0a9w1kywhvd9051a9vnr";
+      sha256 = "0mv7h8bjzgv96kpbmgkmg43rwy96w54kg39vldcdwym6kpqyfgr5";
       type = "gem";
     };
-    version = "0.6.4";
+    version = "2.3.1";
   };
-  multi_json = {
+  filesize = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1raim9ddjh672m32psaa9niw67ywzjbxbdb8iijx3wv9k5b0pk2x";
+      sha256 = "061qmg82mm9xnmnq3b7gbi24g28xk62w0b0nw86gybd07m1jn989";
       type = "gem";
     };
-    version = "1.12.2";
+    version = "0.1.1";
   };
-  multipart-post = {
+  fog-aws = {
+    dependencies = ["fog-core" "fog-json" "fog-xml" "ipaddress"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
+      sha256 = "00skbbgvhqzq6gpgzmw0957n0wf1y3vjgrdyq3sib0ghpyfgmig3";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.0.1";
   };
-  net-scp = {
-    dependencies = ["net-ssh"];
+  fog-core = {
+    dependencies = ["builder" "excon" "formatador"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0b0jqrcsp4bbi4n4mzyf70cp2ysyp6x07j8k8cqgxnvb4i3a134j";
+      sha256 = "02449kh2x3zj9xxszm02vy8zpbsrykvjrg5gj3kqcy2yizy2bhp3";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.45.0";
   };
-  net-sftp = {
-    dependencies = ["net-ssh"];
+  fog-digitalocean = {
+    dependencies = ["fog-core" "fog-json" "fog-xml" "ipaddress"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "04674g4n6mryjajlcd82af8g8k95la4b1bj712dh71hw1c9vhw1y";
+      sha256 = "03wbwp6fcl9ic38w99wv4iab96zzccl2ykmddcp6jvlwyp3x88d9";
       type = "gem";
     };
-    version = "2.1.2";
+    version = "0.4.0";
   };
-  net-ssh = {
+  fog-joyent = {
+    dependencies = ["fog-core" "fog-json"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "07c4v97zl1daabmri9zlbzs6yvkl56z1q14bw74d53jdj0c17nhx";
+      sha256 = "01aihain51b253pvf0al329305vq5w6ndfp18a6hcdqiybzizvb0";
       type = "gem";
     };
-    version = "4.2.0";
+    version = "0.0.1";
   };
-  net-ssh-gateway = {
-    dependencies = ["net-ssh"];
+  fog-json = {
+    dependencies = ["fog-core" "multi_json"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "04ws9bvf3ppvcj9vrnwyabcwv4lz1m66ni443z2cf4wvvqssifsa";
+      sha256 = "1zj8llzc119zafbmfa4ai3z5s7c4vp9akfs0f9l2piyvcarmlkyx";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.2.0";
   };
-  net-ssh-multi = {
-    dependencies = ["net-ssh" "net-ssh-gateway"];
+  fog-openstack = {
+    dependencies = ["fog-core" "fog-json" "ipaddress"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "13kxz9b6kgr9mcds44zpavbndxyi6pvyzyda6bhk1kfmb5c10m71";
+      sha256 = "0vpfklwm8vckxdam1sb0x32adbvdjj7in1vjh96302r9b8bxc5hj";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "0.3.6";
   };
-  net-telnet = {
+  fog-rackspace = {
+    dependencies = ["fog-core" "fog-json" "fog-xml" "ipaddress"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "13qxznpwmc3hs51b76wqx2w29r158gzzh8719kv2gpi56844c8fx";
+      sha256 = "15hqiv60skk4c0gw8ihn4v8vdl0ipbw4yb8zbaq6nyyvg59wfcfm";
       type = "gem";
     };
-    version = "0.1.1";
+    version = "0.1.6";
   };
-  nio4r = {
+  fog-scaleway = {
+    dependencies = ["fog-core" "fog-json"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1n7csawahihc4z0d1888l2c9hlxxd06m093c58gkp1mcbj9bvyb0";
+      sha256 = "1zai3nzvvgxw6ph3d1hxr3334gz4c6rq3r0g2x4x3947l110jnkr";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "0.5.0";
   };
-  nokogiri = {
-    dependencies = ["mini_portile2"];
+  fog-softlayer = {
+    dependencies = ["fog-core" "fog-json"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "105xh2zkr8nsyfaj2izaisarpnkrrl9000y3nyflg9cbzrfxv021";
+      sha256 = "0f2crz9g3s6m6casr3bsdqc7lp55gd22iq99r63zi80fx37c1pzf";
       type = "gem";
     };
-    version = "1.8.1";
+    version = "1.1.4";
   };
-  nori = {
+  fog-xenserver = {
+    dependencies = ["fog-core" "fog-xml" "xmlrpc"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "066wc774a2zp4vrq3k7k8p0fhv30ymqmxma1jj7yg5735zls8agn";
+      sha256 = "0maqa0hchk5pyasn0yjbh3ackb071128s0102adzijhga0k6vvhz";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  fog-xml = {
+    dependencies = ["fog-core" "nokogiri"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "043lwdw2wsi6d55ifk0w3izi5l1d1h0alwyr3fixic7b94kc812n";
+      type = "gem";
+    };
+    version = "0.1.3";
+  };
+  foodcritic = {
+    dependencies = ["cucumber-core" "erubis" "ffi-yajl" "nokogiri" "rake" "rufus-lru" "treetop"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0k9damh9z4240qg9aa3zrl79fq5bwp0w34xqi54hyda89sibmkps";
+      type = "gem";
+    };
+    version = "14.2.0";
+  };
+  formatador = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gc26phrwlmlqrmz4bagq1wd5b7g64avpx0ghxr9xdxcvmlii0l0";
+      type = "gem";
+    };
+    version = "0.2.5";
+  };
+  fuzzyurl = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "03qchs33vfwbsv5awxg3acfmlcrf5xbhnbrc83fdpamwya0glbjl";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  gcewinpass = {
+    dependencies = ["google-api-client"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1sm8c1x0mhg7c346gq20p9jdws4q823y4r6xld9qqyxv45kq1ck4";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  gherkin = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cgcdchwwdm10rsk44frjwqd4ihprhxjbm799nscqy2q1raqfj5s";
+      type = "gem";
+    };
+    version = "5.1.0";
+  };
+  git = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0bf83icwypi3p3pd97vlqbnp3hvf31ncd440m9kh9y7x6yk74wyh";
+      type = "gem";
+    };
+    version = "1.5.0";
+  };
+  google-api-client = {
+    dependencies = ["addressable" "googleauth" "httpclient" "mime-types" "representable" "retriable"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gk6c21na1sizgsi71c6l6gpyjgib863jg991ycmrdnpr12mvs0q";
+      type = "gem";
+    };
+    version = "0.19.8";
+  };
+  googleauth = {
+    dependencies = ["faraday" "jwt" "memoist" "multi_json" "os" "signet"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1747p1dhpvz76i98xnjrvaj785y1232svm0nc8g9by6pz835gp2l";
+      type = "gem";
+    };
+    version = "0.6.6";
+  };
+  gssapi = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0j93nsf9j57p7x4aafalvjg8hia2mmqv3aky7fmw2ck5yci343ix";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  guard = {
+    dependencies = ["formatador" "listen" "lumberjack" "nenv" "notiffany" "pry" "shellany" "thor"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0v9izfzpb3sckmdi9zjgil23dxzz3rli9zjvrc4br25jfjc3dbwy";
+      type = "gem";
+    };
+    version = "2.14.2";
+  };
+  gyoku = {
+    dependencies = ["builder"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wn0sl14396g5lyvp8sjmcb1hw9rbyi89gxng91r7w4df4jwiidh";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+  hashie = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13bdzfp25c8k51ayzxqkbzag3wj5gc1jd8h7d985nsq6pn57g5xh";
+      type = "gem";
+    };
+    version = "3.6.0";
+  };
+  highline = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01ib7jp85xjc4gh4jg0wyzllm46hwv8p0w1m4c75pbgi41fps50y";
+      type = "gem";
+    };
+    version = "1.7.10";
+  };
+  htmlentities = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
+      type = "gem";
+    };
+    version = "4.3.4";
+  };
+  http = {
+    dependencies = ["addressable" "http-cookie" "http-form_data" "http_parser.rb"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kcd9qp8vm1rkyp7gfh8j0dbl3zpi97vz2vbhpbcsdsa7l21a59r";
+      type = "gem";
+    };
+    version = "2.2.2";
+  };
+  http-cookie = {
+    dependencies = ["domain_name"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "004cgs4xg5n6byjs7qld0xhsjq3n6ydfh897myr2mibvh6fjc49g";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  http-form_data = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0j8dwwbfpf8kc0lcsqcgy29lflszd1x4d7kc0f7227892m7r6y0m";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  "http_parser.rb" = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15nidriy0v5yqfjsgsra51wmknxci2n2grliz78sf9pga3n0l7gi";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  httpclient = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "19mxmvghp7ki3klsxwrlwr431li7hm1lczhhj8z4qihl2acy8l99";
+      type = "gem";
+    };
+    version = "2.8.3";
+  };
+  i18n = {
+    dependencies = ["concurrent-ruby"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ppvmla21hssvrfm8g1n2fnb4lxn4yhy9qmmba0imanflgldrjmr";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  ice_nine = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1nv35qg1rps9fsis28hz2cq2fx1i96795f91q4nmkm934xynll2x";
+      type = "gem";
+    };
+    version = "0.11.2";
+  };
+  inifile = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1c5zmk7ia63yw5l2k14qhfdydxwi1sah1ppjdiicr4zcalvfn0xi";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  iniparse = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xbik6838gfh5yq9ahh1m7dzszxlk0g7x5lvhb8amk60mafkrgws";
+      type = "gem";
+    };
+    version = "1.4.4";
+  };
+  inspec = {
+    dependencies = ["addressable" "faraday" "faraday_middleware" "hashie" "htmlentities" "json" "method_source" "mixlib-log" "multipart-post" "parallel" "parslet" "pry" "rspec" "rspec-its" "rubyzip" "semverse" "sslshake" "thor" "tomlrb" "train"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0cb9yl298b1phmicyswimnmv7kqh14kb9b77msv0ggr714sz6prc";
+      type = "gem";
+    };
+    version = "2.2.112";
+  };
+  ipaddress = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1x86s0s11w202j6ka40jbmywkrx8fhq8xiy8mwvnkhllj57hqr45";
+      type = "gem";
+    };
+    version = "0.8.3";
+  };
+  iso8601 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06sqvk4ak2ydihdp2155zg4c7zbg213k7ij3l5wdwi90yqpldvi8";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  jmespath = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1d4wac0dcd1jf6kc57891glih9w57552zgqswgy74d1xhgnk0ngf";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
+  json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01v6jjpvh3gnq6sgllpfqahlgxzj50ailwhj9b3cd20hi2dx0vxp";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  jwt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1w0kaqrbl71cq9sbnixc20x5lqah3hs2i93xmhlfdg2y3by7yzky";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  kartograph = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vx5gs7nmnbkp0271kr8h76a9r67psnhl2f7k8kcl0rd6jsj9yaj";
+      type = "gem";
+    };
+    version = "0.2.7";
+  };
+  kitchen-azurerm = {
+    dependencies = ["azure_mgmt_network" "azure_mgmt_resources" "inifile" "sshkey"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "081a5l4v9c8jfpib5a14q4pyby4gamkqp75q2n03hldh6s34233c";
+      type = "gem";
+    };
+    version = "0.14.5";
+  };
+  kitchen-digitalocean = {
+    dependencies = ["droplet_kit" "test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bzbkffp5z800nszcngks89akc0dij42lgcaw799w9ahbm6bkj5h";
+      type = "gem";
+    };
+    version = "0.10.1";
+  };
+  kitchen-dokken = {
+    dependencies = ["docker-api" "lockfile" "test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0d1017rkfflzmds788dq8fxmkcmzhf52j6p50yysjdlyp82rnhh0";
+      type = "gem";
+    };
+    version = "2.6.7";
+  };
+  kitchen-ec2 = {
+    dependencies = ["aws-sdk" "excon" "multi_json" "retryable" "test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1g7cbr2dy697d99awifd8pxa8b7mmjmmv5p8hsbgac7yfgc343x9";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  kitchen-google = {
+    dependencies = ["gcewinpass" "google-api-client" "test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1drkr192byp95jlw73310d3gf5zh5hhygh00d791kf9ikbvfd76a";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  kitchen-hyperv = {
+    dependencies = ["test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0y1nhgilgq28c005mkwc754d766sis7h7pphn6fgj8lb2wmrarym";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+  kitchen-inspec = {
+    dependencies = ["hashie" "inspec" "test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "143yskbyw8k9iv664pvxnvibp2ja4lsyvg9dyy2y9vyrpbb6l28a";
+      type = "gem";
+    };
+    version = "0.24.0";
+  };
+  kitchen-vagrant = {
+    dependencies = ["test-kitchen"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0apvdw1j5m657qgrmjz3nry1slc4rwpas53y93w8f5fg21cnj265";
+      type = "gem";
+    };
+    version = "1.3.4";
+  };
+  knife-acl = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17ri543gx1084xj9mrhgqp4637icz8hsaz8qymyavqbk1balzpyn";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  knife-cloud = {
+    dependencies = ["chef" "knife-windows" "mixlib-shellout"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rd4fgv8sczkajbrlr8vlfpvd215nipzn0yhwg58lycjjlcliijm";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  knife-ec2 = {
+    dependencies = ["fog-aws" "knife-windows"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01p0axzzgxsv7qa3lxx4dm4qbxbc67lvwzdligiymvv5l5g19bm7";
+      type = "gem";
+    };
+    version = "0.19.10";
+  };
+  knife-google = {
+    dependencies = ["gcewinpass" "google-api-client" "knife-cloud"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1a1kmcjfav179xw75fiq6fl64mx6za81rqarrav60p1fxss664h7";
+      type = "gem";
+    };
+    version = "3.3.0";
+  };
+  knife-opc = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "091sx533b16bps03x8s1306w0009fpcq64maahsj1qrkdknlr2w2";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  knife-push = {
+    dependencies = ["chef"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "11bv8jbwd3ipi2rc21jfvnzxxrkdxw26zql1h6i5ncg7iaaf0dm0";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  knife-spork = {
+    dependencies = ["app_conf" "chef" "diffy" "git"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rcry9fbsi9kqfi8rrdda17yzmfyg21g9jv01sgzg1sj59kzb79s";
+      type = "gem";
+    };
+    version = "1.7.2";
+  };
+  knife-tidy = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ha2dj444ljlkyyx8prc51rg8hph78w097lylh8992lswy88gjac";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  knife-vsphere = {
+    dependencies = ["chef-vault" "filesize" "knife-windows" "netaddr" "rbvmomi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1jvgww93zv0zrpxzfb0zk8q4hzq88nfsgpqk03y6p6dwlg5w955s";
+      type = "gem";
+    };
+    version = "2.1.1";
+  };
+  knife-windows = {
+    dependencies = ["winrm" "winrm-elevated"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1m41sg8aj3zw5rignyhyv50h4zpdcdxjxhdxda13ln59hpay3fb7";
+      type = "gem";
+    };
+    version = "1.9.1";
+  };
+  libyajl2 = {
+    source = {
+      sha256 = "0n5j0p8dxf9xzb9n4bkdr8w0a8gg3jzrn9indri3n0fv90gcs5qi";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  listen = {
+    dependencies = ["rb-fsevent" "rb-inotify" "ruby_dep"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01v5mrnfqm6sgm8xn2v5swxsn1wlmq7rzh2i48d4jzjsc7qvb6mx";
+      type = "gem";
+    };
+    version = "3.1.5";
+  };
+  little-plugger = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1frilv82dyxnlg8k1jhrvyd73l6k17mxc5vwxx080r4x1p04gwym";
+      type = "gem";
+    };
+    version = "1.1.4";
+  };
+  lockfile = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0dij3ijywylvfgrpi2i0k17f6w0wjhnjjw0k9030f54z56cz7jrr";
+      type = "gem";
+    };
+    version = "2.1.3";
+  };
+  logging = {
+    dependencies = ["little-plugger" "multi_json"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06j6iaj89h9jhkx1x3hlswqrfnqds8br05xb1qra69dpvbdmjcwn";
+      type = "gem";
+    };
+    version = "2.2.2";
+  };
+  logify = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "19xhx5brrp5pk688mdgnn61631khghd72dla8ab4j6n86hzkk9fy";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  lumberjack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06im7gcg42x77yhz2w5da2ly9xz0n0c36y5ks7xs53v0l9g0vf5n";
+      type = "gem";
+    };
+    version = "1.0.13";
+  };
+  memoist = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0pq8fhqh8w25qcw9v3vzfb0i6jp0k3949ahxc3wrwz2791dpbgbh";
+      type = "gem";
+    };
+    version = "0.16.0";
+  };
+  method_source = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xqj21j3vfq4ldia6i2akhn2qd84m0iqcnsl49kfpq3xk6x0dzgn";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  mime-types = {
+    dependencies = ["mime-types-data"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0fjxy1jm52ixpnv3vg9ld9pr9f35gy0jp66i1njhqjvmnvq0iwwk";
+      type = "gem";
+    };
+    version = "3.2.2";
+  };
+  mime-types-data = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "07wvp0aw2gjm4njibb70as6rh5hi1zzri5vky1q6jx95h8l56idc";
+      type = "gem";
+    };
+    version = "3.2018.0812";
+  };
+  mini_portile2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13d32jjadpjj6d2wdhkfpsmy68zjx90p49bgf8f7nkpz86r1fr11";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  minitar = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1pcx0rpi39xmbg15qpx5xqgvn9pp91vma4rmrw013k6dbvfxqp6z";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  minitest = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0icglrhghgwdlnzzp4jf76b0mbc71s80njn5afyfjn4wqji8mqbq";
+      type = "gem";
+    };
+    version = "5.11.3";
+  };
+  mixlib-archive = {
+    dependencies = ["mixlib-log"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05p3bsz5si4fmy5blbkfv4zx1dwb2s5x2kqhx0330kvv8jd48b6p";
+      type = "gem";
+    };
+    version = "0.4.16";
+  };
+  mixlib-authentication = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0d6h4fmvcqglzpv1im0qrg1vzmkb02dl2hlsy799ra2j1lyrr6jy";
+      type = "gem";
+    };
+    version = "2.1.1";
+  };
+  mixlib-cli = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0647msh7kp7lzyf6m72g6snpirvhimjm22qb8xgv9pdhbcrmcccp";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+  mixlib-config = {
+    dependencies = ["tomlrb"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04fcjw2b4vii4mw5ncdpahpxprxg3r4jxkcf7ll86fm960bv37m8";
+      type = "gem";
+    };
+    version = "2.2.13";
+  };
+  mixlib-install = {
+    dependencies = ["mixlib-shellout" "mixlib-versioning" "thor"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0n765q2a5hqv1h948vhlnz3q4dgbav4v6xr7gls828rhirq5raxy";
+      type = "gem";
+    };
+    version = "3.11.5";
+  };
+  mixlib-log = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "02qyzl5r0d00qf98wkljg5fjsynl56nfyy122w55lf55dh4mwzj5";
+      type = "gem";
+    };
+    version = "2.0.4";
+  };
+  mixlib-shellout = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15fbphhln3mdqi8g7l2nxfwm0lhyglyxy79587x4cqwhahahkw1a";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  mixlib-versioning = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04ayjzsqqgi0ax8c657wwnmclxh53jvn82mnsf7jb2h7fzlb59v3";
+      type = "gem";
+    };
+    version = "1.2.2";
+  };
+  molinillo = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hh40z1adl4lw16dj4hxgabx4rr28mgqycih1y1d91bwww0jjdg6";
+      type = "gem";
+    };
+    version = "0.6.6";
+  };
+  ms_rest = {
+    dependencies = ["concurrent-ruby" "faraday" "timeliness"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xn0dc397ivfpihmkziihl0jvy6x5jcckgzqgis1driisgp4iswy";
+      type = "gem";
+    };
+    version = "0.7.3";
+  };
+  ms_rest_azure = {
+    dependencies = ["concurrent-ruby" "faraday" "faraday-cookie_jar" "ms_rest"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "179q6vf830bklal0lqz03ghq4miipnradg7ynljba6xmgl0ifdp3";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  multi_json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rl0qy4inf1mp8mybfk56dfga0mvx97zwpmq5xmiwl5r770171nv";
+      type = "gem";
+    };
+    version = "1.13.1";
+  };
+  multi_test = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1sx356q81plr67hg16jfwz9hcqvnk03bd9n75pmdw8pfxjfy1yxd";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
+  multipart-post = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  nenv = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0r97jzknll9bhd8yyg2bngnnkj8rjhal667n7d32h8h7ny7nvpnr";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  net-scp = {
+    dependencies = ["net-ssh"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0b0jqrcsp4bbi4n4mzyf70cp2ysyp6x07j8k8cqgxnvb4i3a134j";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  net-sftp = {
+    dependencies = ["net-ssh"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04674g4n6mryjajlcd82af8g8k95la4b1bj712dh71hw1c9vhw1y";
+      type = "gem";
+    };
+    version = "2.1.2";
+  };
+  net-ssh = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "07c4v97zl1daabmri9zlbzs6yvkl56z1q14bw74d53jdj0c17nhx";
+      type = "gem";
+    };
+    version = "4.2.0";
+  };
+  net-ssh-gateway = {
+    dependencies = ["net-ssh"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04ws9bvf3ppvcj9vrnwyabcwv4lz1m66ni443z2cf4wvvqssifsa";
+      type = "gem";
+    };
+    version = "1.3.0";
+  };
+  net-ssh-multi = {
+    dependencies = ["net-ssh" "net-ssh-gateway"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13kxz9b6kgr9mcds44zpavbndxyi6pvyzyda6bhk1kfmb5c10m71";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  net-telnet = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13qxznpwmc3hs51b76wqx2w29r158gzzh8719kv2gpi56844c8fx";
+      type = "gem";
+    };
+    version = "0.1.1";
+  };
+  netaddr = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1iq0kshwqnny9fg4symj80k4i8lq1p8pr5fffpj2ng9ylcyvph99";
+      type = "gem";
+    };
+    version = "1.5.1";
+  };
+  nokogiri = {
+    dependencies = ["mini_portile2"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0byyxrazkfm29ypcx5q4syrv126nvjnf7z6bqi01sqkv4llsi4qz";
+      type = "gem";
+    };
+    version = "1.8.5";
+  };
+  nori = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "066wc774a2zp4vrq3k7k8p0fhv30ymqmxma1jj7yg5735zls8agn";
       type = "gem";
     };
     version = "2.6.0";
   };
-  octokit = {
-    dependencies = ["sawyer"];
+  notiffany = {
+    dependencies = ["nenv" "shellany"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0x838fa5il0dd9zbm3lxkpbfxcf5fxv9556mayc2mxsdl5ghv8nx";
+      type = "gem";
+    };
+    version = "0.1.1";
+  };
+  octokit = {
+    dependencies = ["sawyer"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1lki5vlsiijdmhaqdvr29zmcyvrlmkgi0x92hgan2194l2ikfjlh";
+      type = "gem";
+    };
+    version = "4.12.0";
+  };
+  ohai = {
+    dependencies = ["chef-config" "ffi" "ffi-yajl" "ipaddress" "mixlib-cli" "mixlib-config" "mixlib-log" "mixlib-shellout" "plist" "systemu" "wmi-lite"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1di10rfbcy4s4w4qf3jggkbs29m5byf7g300318s3vnkj3b7djjb";
+      type = "gem";
+    };
+    version = "14.5.4";
+  };
+  opscode-pushy-client = {
+    dependencies = ["chef" "ffi-rzmq" "ohai" "uuidtools"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05kxqnzlxcc98ib2yj7pvg8kn75bb1gzwwlcmd2ynyzpsvilj0iz";
+      type = "gem";
+    };
+    version = "2.4.11";
+  };
+  os = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1s401gvhqgs2r8hh43ia205mxsy1wc0ib4k76wzkdpspfcnfr1rk";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  paint = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1z1fqyyc2jiv6yabv467h652cxr2lmxl5gqqg7p14y28kdqf0nhj";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
+  parallel = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01hj8v1qnyl5ndrs33g8ld8ibk0rbcqdpkpznr04gkbxd11pqn67";
+      type = "gem";
+    };
+    version = "1.12.1";
+  };
+  parser = {
+    dependencies = ["ast"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1zp89zg7iypncszxsjp8kiccrpbdf728jl449g6cnfkz990fyb5k";
+      type = "gem";
+    };
+    version = "2.5.1.2";
+  };
+  parslet = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "12nrzfwjphjlakb9pmpj70hgjwgzvnr8i1zfzddifgyd44vspl88";
+      type = "gem";
+    };
+    version = "1.8.2";
+  };
+  pastel = {
+    dependencies = ["equatable" "tty-color"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1yf30d9kzpm96gw9kwbv31p0qigwfykn8qdis5950plnzgc1vlp1";
+      type = "gem";
+    };
+    version = "0.7.2";
+  };
+  plist = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1f27kj49v76psqxgcwvwc63cf7va2bszmmw2qrrd281qzi2if79l";
+      type = "gem";
+    };
+    version = "3.4.0";
+  };
+  polyglot = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  powerpack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1r51d67wd467rpdfl6x43y84vwm8f5ql9l9m85ak1s2sp3nc5hyv";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
+  proxifier = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1abzlg39cfji1nx3i8kmb5k3anr2rd392yg2icms24wkqz9g9zj0";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  pry = {
+    dependencies = ["coderay" "method_source"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mh312k3y94sj0pi160wpia0ps8f4kmzvm505i6bvwynfdh7v30g";
+      type = "gem";
+    };
+    version = "0.11.3";
+  };
+  pry-byebug = {
+    dependencies = ["byebug" "pry"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0h6cm7bi0y7ysjgwws3paaipqdld6c0m0niazrjahhpz88qqq1g4";
+      sha256 = "0y2758593i2ij0nhmv0j1pbdfx2cgi52ns6wkij0frgnk2lf650g";
       type = "gem";
     };
-    version = "4.7.0";
+    version = "3.6.0";
   };
-  ohai = {
-    dependencies = ["chef-config" "ffi" "ffi-yajl" "ipaddress" "mixlib-cli" "mixlib-config" "mixlib-log" "mixlib-shellout" "plist" "systemu" "wmi-lite"];
+  pry-remote = {
+    dependencies = ["pry" "slop"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "05dx2nsswcnd9f7qvz4jgiwwh18z4qbx6mqvflzlx276adx68i0s";
+      sha256 = "10g1wrkcy5v5qyg9fpw1cag6g5rlcl1i66kn00r7kwqkzrdhd7nm";
       type = "gem";
     };
-    version = "13.7.0";
+    version = "0.1.8";
   };
-  paint = {
+  pry-stack_explorer = {
+    dependencies = ["binding_of_caller" "pry"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1z1fqyyc2jiv6yabv467h652cxr2lmxl5gqqg7p14y28kdqf0nhj";
+      sha256 = "10a529nz3pbn6by4f2mlrwnhg6amw0p2dphxljhmj0zkk9df3g5s";
       type = "gem";
     };
-    version = "1.0.1";
+    version = "0.4.9.2";
   };
-  parallel = {
+  public_suffix = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0qv2yj4sxr36ga6xdxvbq9h05hn10bwcbkqv6j6q1fiixhsdnnzd";
+      sha256 = "08q64b5br692dd3v0a9wq9q5dvycc6kmiqmjbdxkxbfizggsvx6l";
       type = "gem";
     };
-    version = "1.12.0";
+    version = "3.0.3";
   };
-  parser = {
-    dependencies = ["ast"];
+  r18n-core = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0bqc29xx4zwlshvi6krrd0sl82d7xjfhcrxvgf38wvdqcl3b7ck3";
+      sha256 = "024w6v1wzpv5pyq4xqb9433rwfa0dl2fycsyd4hci36k214dfwdf";
       type = "gem";
     };
-    version = "2.4.0.2";
+    version = "3.1.2";
   };
-  parslet = {
+  r18n-desktop = {
+    dependencies = ["r18n-core"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "15ls4zgarhic522r767nbsfn7hddrhd7zv8hvlx5flas8b2ybirf";
+      sha256 = "0grcpycgbsnpr4g7lqswjm028jik4p1bk4nc3ri64780vq7c7cw1";
       type = "gem";
     };
-    version = "1.8.1";
+    version = "3.1.2";
   };
-  plist = {
+  rack = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0k0pyqrjcz9kn1b3ahsfs9aqym7s7yzz0vavya0zn0mca3jw2zqc";
+      sha256 = "158hbn7rlc3czp2vivvam44dv6vmzz16qrh5dbzhfxbfsgiyrqw1";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "2.0.5";
   };
-  polyglot = {
+  rainbow = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      sha256 = "0bb2fpjspydr6x0s8pn1pqkzmxszvkfapv0p4627mywl7ky4zkhk";
       type = "gem";
     };
-    version = "0.3.5";
+    version = "3.0.0";
   };
-  powerpack = {
+  rake = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1fnn3fli5wkzyjl4ryh0k90316shqjfnhydmc7f8lqpi0q21va43";
+      sha256 = "1idi53jay34ba9j68c3mfr9wwkg3cd9qh0fn9cg42hv72c6q8dyg";
       type = "gem";
     };
-    version = "0.1.1";
+    version = "12.3.1";
   };
-  proxifier = {
+  rb-fsevent = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1abzlg39cfji1nx3i8kmb5k3anr2rd392yg2icms24wkqz9g9zj0";
+      sha256 = "1lm1k7wpz69jx7jrc92w3ggczkjyjbfziq5mg62vjnxmzs383xx8";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "0.10.3";
   };
-  pry = {
-    dependencies = ["coderay" "method_source"];
+  rb-inotify = {
+    dependencies = ["ffi"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1mh312k3y94sj0pi160wpia0ps8f4kmzvm505i6bvwynfdh7v30g";
+      sha256 = "0yfsgw5n7pkpyky6a9wkf1g9jafxb0ja7gz0qw0y14fd2jnzfh71";
       type = "gem";
     };
-    version = "0.11.3";
+    version = "0.9.10";
   };
-  public_suffix = {
+  rb-readline = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0mvzd9ycjw8ydb9qy3daq3kdzqs2vpqvac4dqss6ckk4rfcjc637";
+      sha256 = "14w79a121czmvk1s953qfzww30mqjb2zc0k9qhi0ivxxk3hxg6wy";
       type = "gem";
     };
-    version = "3.0.1";
+    version = "0.5.5";
   };
-  rack = {
+  rbvmomi = {
+    dependencies = ["builder" "json" "nokogiri" "trollop"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1kczgp2zwcrvp257dl8j4y3mnyqflxr7rn4vl9w1rwblznx9n74c";
+      sha256 = "1xig4vwwkkzqbyvcz7lh4jc740cmgmciy7cr2c8lkvx00bd563pi";
       type = "gem";
     };
-    version = "2.0.3";
+    version = "1.13.0";
   };
-  rainbow = {
-    dependencies = ["rake"];
+  rdoc = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "08w2ghc5nv0kcq5b257h7dwjzjz1pqcavajfdx2xjyxqsvh2y34w";
+      sha256 = "0anv42cqcdc6g4n386mrva7mgav5i0c2ry3yzvzzc6z6hymkmcr7";
       type = "gem";
     };
-    version = "2.2.2";
+    version = "6.0.4";
   };
-  rake = {
+  rdp-ruby-wmi = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "190p7cs8zdn07mjj6xwwsdna3g0r98zs4crz7jh2j2q5b0nbxgjf";
+      sha256 = "052np0ca7381wr3mfri5ddlbsx9w0n4yqzw2dc6ji89ljvs9xzlr";
       type = "gem";
     };
-    version = "12.3.0";
+    version = "0.3.1";
   };
-  retryable = {
+  representable = {
+    dependencies = ["declarative" "declarative-option" "uber"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1pxv5xgr08s9gv5npj7h3raxibywznrv2wcrb85ibhlhzgzcxggf";
+      sha256 = "0qm9rgi1j5a6nv726ka4mmixivlxfsg91h8rpp72wwd4vqbkkm07";
       type = "gem";
     };
-    version = "2.0.4";
+    version = "3.0.4";
+  };
+  resource_kit = {
+    dependencies = ["addressable"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05is1hkhcf6bm6allvd6a4w8wlwpd78h91sfmn78kvylg6isj0pv";
+      type = "gem";
+    };
+    version = "0.1.7";
+  };
+  retriable = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1q48hqws2dy1vws9schc0kmina40gy7sn5qsndpsfqdslh65snha";
+      type = "gem";
+    };
+    version = "3.1.2";
   };
-  ridley = {
-    dependencies = ["addressable" "buff-config" "buff-extensions" "buff-ignore" "buff-shell_out" "celluloid" "celluloid-io" "chef-config" "erubis" "faraday" "hashie" "httpclient" "json" "mixlib-authentication" "retryable" "semverse" "varia_model"];
+  retryable = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0n2ykdnr1cn9fk8ns2dh3qf7g5dywl8p8kw4zbw4amb4v5xlkwjh";
+      sha256 = "1pxv5xgr08s9gv5npj7h3raxibywznrv2wcrb85ibhlhzgzcxggf";
       type = "gem";
     };
-    version = "5.1.1";
+    version = "2.0.4";
   };
   rspec = {
     dependencies = ["rspec-core" "rspec-expectations" "rspec-mocks"];
@@ -843,10 +1753,10 @@
     dependencies = ["rspec-support"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "15c4mgivvs9hpi0i1a8gypdl1f0hg6xknsbizgpm3khc95lqd9r9";
+      sha256 = "0zvjbymx3avxm3lf8v4gka3a862vnaxldmwvp6767bpy48nhnvjj";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   rspec-expectations = {
     dependencies = ["diff-lcs" "rspec-support"];
@@ -878,10 +1788,10 @@
   rspec-support = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0hvpqpkh7j5rbwkkc0qwicwpgn0xlnpq935ikmx8n1wxxf553v3p";
+      sha256 = "1nl30xb6jmcl0awhqp6jycl01wdssblifwy921phfml70rd9flj1";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   rspec_junit_formatter = {
     dependencies = ["builder" "rspec-core"];
@@ -896,18 +1806,42 @@
     dependencies = ["parallel" "parser" "powerpack" "rainbow" "ruby-progressbar" "unicode-display_width"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0cy2plq67b47ql06ypx3svbnnjmr2q616scwyhfd6330cg0aacf1";
+      sha256 = "17qnk66q4diny1bvzbwsl1d5a26nj0mjzc2425h6nyp3xqjipz11";
+      type = "gem";
+    };
+    version = "0.55.0";
+  };
+  ruby-prof = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "02z4lh1iv1d8751a1l6r4hfc9mp61gf80g4qc4l6gbync3j3hf2c";
       type = "gem";
     };
-    version = "0.51.0";
+    version = "0.17.0";
   };
   ruby-progressbar = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1igh1xivf5h5g3y5m9b4i4j2mhz2r43kngh4ww3q1r80ch21nbfk";
+      sha256 = "1cv2ym3rl09svw8940ny67bav7b2db4ms39i4raaqzkf59jmhglk";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.10.0";
+  };
+  ruby-shadow = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "18cl44p7la46axzfx41vs5i99sc17x9sxzizcmx1js9in3pjzs65";
+      type = "gem";
+    };
+    version = "2.5.0";
+  };
+  ruby_dep = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1c1bkl97i9mkcvkn1jks346ksnvnnp84cs22gwl0vd7radybrgy5";
+      type = "gem";
+    };
+    version = "1.5.0";
   };
   rubyntlm = {
     source = {
@@ -920,10 +1854,10 @@
   rubyzip = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06js4gznzgh8ac2ldvmjcmg9v1vg9llm357yckkpylaj6z456zqz";
+      sha256 = "1n1lb2sdwh9h27y244hxzg1lrxxg2m53pk1vq7p33bna003qkyrj";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.2.2";
   };
   rufus-lru = {
     source = {
@@ -933,14 +1867,6 @@
     };
     version = "1.1.0";
   };
-  safe_yaml = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1hly915584hyi9q9vgd968x2nsi5yag9jyf5kq60lwzi5scr7094";
-      type = "gem";
-    };
-    version = "1.0.4";
-  };
   sawyer = {
     dependencies = ["addressable" "faraday"];
     source = {
@@ -975,6 +1901,31 @@
     };
     version = "2.3";
   };
+  shellany = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ryyzrj1kxmnpdzhlv4ys3dnl2r5r3d2rs2jwzbnd1v96a8pl4hf";
+      type = "gem";
+    };
+    version = "0.0.1";
+  };
+  signet = {
+    dependencies = ["addressable" "faraday" "jwt" "multi_json"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "14rhv3riz6ki4ix4l79b6ckq7d015673gxkxvzdcxjl1h8plpdcy";
+      type = "gem";
+    };
+    version = "0.10.0";
+  };
+  slop = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00w8g3j7k7kl8ri2cf1m58ckxk8rn350gp4chfscmgv6pq1spk3n";
+      type = "gem";
+    };
+    version = "3.6.0";
+  };
   solve = {
     dependencies = ["molinillo" "semverse"];
     source = {
@@ -988,10 +1939,18 @@
     dependencies = ["net-scp" "net-ssh" "net-telnet" "sfl"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1dh4ydl4rr6dc8dw9nqns9z3d4f5inmpjnspnvgppvy9hk9lnx9h";
+      sha256 = "1daafxmq899cb7m8bgxhcmf3ayr3daizyaccvgfr4x22cw14apma";
+      type = "gem";
+    };
+    version = "2.76.2";
+  };
+  sshkey = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0g02lh50jd5z4l9bp7xirnfn3n1dh9lr06dv3xh0kr3yhsny059h";
       type = "gem";
     };
-    version = "2.72.1";
+    version = "1.9.0";
   };
   sslshake = {
     source = {
@@ -1001,6 +1960,23 @@
     };
     version = "1.2.0";
   };
+  stove = {
+    dependencies = ["chef-api" "logify"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rg9ylwjh18rngvzqgsqr967i64nn9k161jp7k39xm8f7ym4k1z6";
+      type = "gem";
+    };
+    version = "6.0.0";
+  };
+  structured_warnings = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1d6q0rqnb5ishp8ylm8babwxfsdwy6mwybd702281h4q9zyc12i5";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   syslog-logger = {
     source = {
       remotes = ["https://rubygems.org"];
@@ -1018,64 +1994,155 @@
     version = "2.6.5";
   };
   test-kitchen = {
-    dependencies = ["mixlib-install" "mixlib-shellout" "net-scp" "net-ssh" "net-ssh-gateway" "safe_yaml" "thor" "winrm" "winrm-elevated" "winrm-fs"];
+    dependencies = ["mixlib-install" "mixlib-shellout" "net-scp" "net-ssh" "net-ssh-gateway" "thor" "winrm" "winrm-elevated" "winrm-fs"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0wypsc0yl5zgw4f39i8nwq35z0lnjpqx333w9ginmiifs9jydlvm";
+      sha256 = "0cp80lxhv6mi5crbmkjxzjqx4nh8m7rhx0vivhfk1y8inzg9vyc5";
       type = "gem";
     };
-    version = "1.19.2";
+    version = "1.23.2";
   };
   thor = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
+      sha256 = "0nmqpyj642sk4g16nkbq6pj856adpv91lp4krwhqkh2iw63aszdl";
+      type = "gem";
+    };
+    version = "0.20.0";
+  };
+  thread_safe = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
+      type = "gem";
+    };
+    version = "0.3.6";
+  };
+  timeliness = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vf08krfysrx2i8p3r4n2d31b2ccmci6rdhki2jwwci345sfvfxg";
       type = "gem";
     };
-    version = "0.19.1";
+    version = "0.3.8";
   };
-  timers = {
-    dependencies = ["hitimes"];
+  toml-rb = {
+    dependencies = ["citrus"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1jx4wb0x182gmbcs90vz0wzfyp8afi1mpl9w5ippfncyk4kffvrz";
+      sha256 = "0z84jr5755xrzk0d585s2608g8h30s3nil8wy32nzvnzxnpr62g7";
       type = "gem";
     };
-    version = "4.0.4";
+    version = "1.1.2";
   };
   tomlrb = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "09gh67v8s1pr7c37490sjp782gi4wf9k9cadp4l926h1sp27bcgz";
+      sha256 = "1x3bg9mmma1gsl5j5kc9m8m77w6qwcq6ix2d0kwi5rcwpr7siyx6";
       type = "gem";
     };
-    version = "1.2.6";
+    version = "1.2.7";
   };
   train = {
-    dependencies = ["docker-api" "json" "mixlib-shellout" "net-scp" "net-ssh" "winrm" "winrm-fs"];
+    dependencies = ["aws-sdk" "azure_graph_rbac" "azure_mgmt_resources" "docker-api" "google-api-client" "googleauth" "inifile" "json" "mixlib-shellout" "net-scp" "net-ssh" "winrm" "winrm-fs"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1ic719ghmyvf93p4y91y00rc09s946sg4n1h855yip9h5795q9i5";
+      sha256 = "02s0qlg25mnmk4idi4mjh7brvzwnd9g41332k5nfnlvpwp0499g2";
       type = "gem";
     };
-    version = "0.31.1";
+    version = "1.4.37";
   };
   treetop = {
     dependencies = ["polyglot"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0sdkd1v2h8dhj9ncsnpywmqv7w1mdwsyc5jwyxlxwriacv8qz8bd";
+      sha256 = "0g31pijhnv7z960sd09lckmw9h8rs3wmc8g4ihmppszxqm99zpv7";
+      type = "gem";
+    };
+    version = "1.6.10";
+  };
+  trollop = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "074h7lns72kg1dl5gvz5apl3xz1i0axbnbc01pf2kbw4q0lkpnp4";
+      type = "gem";
+    };
+    version = "2.9.9";
+  };
+  tty-color = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0zz5xa6xbrj69h334d8nx7z732fz80s1a0b02b53mim95p80s7bk";
+      type = "gem";
+    };
+    version = "0.4.3";
+  };
+  tty-cursor = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1f4rsapf4apaxn11xnqrq7axgrlvn6pdlqxqb2g34jnpfh5yrk1i";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  tty-spinner = {
+    dependencies = ["tty-cursor"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xv5bycgmiyx00bq0kx2bdixi3h1ffi86mwj858gqbxlpjbzsi94";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  tzinfo = {
+    dependencies = ["thread_safe"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1fjx9j327xpkkdlxwmkl3a8wqj7i4l4jwlrv3z13mg95z9wl253z";
+      type = "gem";
+    };
+    version = "1.2.5";
+  };
+  uber = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1p1mm7mngg40x05z52md3mbamkng0zpajbzqjjwmsyw0zw3v9vjv";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
+  ubuntu_ami = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0maz38jb311bg64xlm6qd1gklp48hlr80bcp97v635msza0f17xk";
+      type = "gem";
+    };
+    version = "0.4.1";
+  };
+  unf = {
+    dependencies = ["unf_ext"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
+      type = "gem";
+    };
+    version = "0.1.4";
+  };
+  unf_ext = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06p1i6qhy34bpb8q8ms88y6f2kz86azwm098yvcc0nyqk9y729j1";
       type = "gem";
     };
-    version = "1.6.9";
+    version = "0.0.7.5";
   };
   unicode-display_width = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "12pi0gwqdnbx1lv5136v3vyr0img9wr0kxcn4wn54ipq4y41zxq8";
+      sha256 = "0040bsdpcmvp8w31lqi2s9s4p4h031zv52401qidmh25cgyh4a57";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.4.0";
   };
   uuidtools = {
     source = {
@@ -1085,14 +2152,113 @@
     };
     version = "2.1.5";
   };
-  varia_model = {
-    dependencies = ["buff-extensions" "hashie"];
+  virtus = {
+    dependencies = ["axiom-types" "coercible" "descendants_tracker" "equalizer"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0kgj37rc3yia4pr5pma0psgar6xjk064qdfii3nwr6dj1v73cyxz";
+      sha256 = "06iphwi3c4f7y9i2rvhvaizfswqbaflilziz4dxqngrdysgkn1fk";
       type = "gem";
     };
-    version = "0.6.0";
+    version = "1.0.5";
+  };
+  win32-dir = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "11glrnqzkx6lanhn91skdn62f204cyq2l2iqs8gdncnb0bi55861";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+  win32-event = {
+    dependencies = ["win32-ipc"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mam8k89b2hrqly31kz17qvxwsnbb3v5bxy1yd51d2yc5sgrrjfb";
+      type = "gem";
+    };
+    version = "0.6.3";
+  };
+  win32-eventlog = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0sq5wjbj038s7y09yq4p8a9p99llf3lw9hzfzmxw7lwgfgkddmqq";
+      type = "gem";
+    };
+    version = "0.6.3";
+  };
+  win32-ipc = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "185pgr2vqfvq8hcjrv0z7n7sk9m4lixag97l2q1vfwhi6ynd60nj";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
+  win32-mmap = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0l81wm2bb2xxc5s55949r2qqb3s7gndmpbz2vb7y6p6hn2pf52ap";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  win32-mutex = {
+    dependencies = ["win32-ipc"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05hcmzcpsivsn9ixw4fv1999hj6jdqnj380szlqqyxq9hsl50mgp";
+      type = "gem";
+    };
+    version = "0.4.3";
+  };
+  win32-process = {
+    dependencies = ["ffi"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17cqafasyzxxk74g79sxvzv01s669qnxwdpwh37jjjxqgw2lbvkc";
+      type = "gem";
+    };
+    version = "0.8.3";
+  };
+  win32-service = {
+    dependencies = ["ffi" "ffi-win32-extensions"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1r8ckhqmlli5220l92m1lrhlci8jc8pqm48dirhigq2w25yv0sxm";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
+  win32-taskscheduler = {
+    dependencies = ["ffi" "structured_warnings"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1zwwvc7vqgl306s2ql5f9l3fz46nwqlkp9y5j7l1ws7xpjq6pdgd";
+      type = "gem";
+    };
+    version = "1.0.10";
+  };
+  windows-api = {
+    dependencies = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1m86z2iyb3g06sjphhkf9dd27rhf02hh4ba05f24m4qzzbjnw2v1";
+      type = "gem";
+    };
+    version = "0.4.4";
+  };
+  windows-pr = {
+    dependencies = ["windows-api"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1sx98y7r3ix6ma47dqhkkckyfvvnva0pjvgq6aq5fpfy8byp4qax";
+      type = "gem";
+    };
+    version = "1.2.6";
   };
   winrm = {
     dependencies = ["builder" "erubis" "gssapi" "gyoku" "httpclient" "logging" "nori" "rubyntlm"];
@@ -1116,10 +2282,10 @@
     dependencies = ["erubis" "logging" "rubyzip" "winrm"];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0vax34qbr3n6jifxyzr4nngaz8vrmzw6ydw21cnnrhidfkqgh7ja";
+      sha256 = "17y7c9vnf35ci0jpaz0gw5kygsp4n8z0sfkhxglg3qwf008grbcb";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.3.0";
   };
   wmi-lite = {
     source = {
@@ -1129,4 +2295,20 @@
     };
     version = "1.0.0";
   };
-}
\ No newline at end of file
+  xmlrpc = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1s744iwblw262gj357pky3d9fcx9hisvla7rnw29ysn5zsb6i683";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  yard = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lmmr1839qgbb3zxfa7jf5mzy17yjl1yirwlgzdhws4452gqhn67";
+      type = "gem";
+    };
+    version = "0.9.16";
+  };
+}
