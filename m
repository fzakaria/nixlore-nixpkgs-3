From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Mon, 27 Aug 2018 08:16:55 +0000
Message-ID: <36880.c416151360@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-416151360
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening again on current nixpkgs master with bundler conflicting between rubygems bundler version 1.16.2 and bundler 1.16.3.

I managed to fix it by patching vagrant like
```diff
diff --git a/lib/vagrant/bundler.rb b/lib/vagrant/bundler.rb
index 301e40e37..e361ab510 100644
--- a/lib/vagrant/bundler.rb
+++ b/lib/vagrant/bundler.rb
@@ -217,7 +217,7 @@ module Vagrant
       source_list = {}
       system_plugins = plugins.map do |plugin_name, plugin_info|
         plugin_name if plugin_info["system"]
-      end.compact
+      end.compact << "bundler"
       installer_set = VagrantSet.new(:both)
       installer_set.system_plugins = system_plugins```
