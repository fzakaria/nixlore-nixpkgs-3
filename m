From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] updated Gemfile... still needs to be fixed up though
Date: Sun, 19 Aug 2018 20:52:35 +0000
Message-ID: <45353.patch.e180796caae6@nixpkgs.nixlore.dev>
In-Reply-To: <45353@nixpkgs.nixlore.dev>
References: <45353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45353/commits/e180796caae6ea053c316c04f22d519848ed3563
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/redmine/Gemfile | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
index 2ff32549942d..744d6bfdd74e 100644
--- a/pkgs/applications/version-management/redmine/Gemfile
+++ b/pkgs/applications/version-management/redmine/Gemfile
@@ -58,8 +58,11 @@ end
 # configuration file
 require 'erb'
 require 'yaml'
+
+# NixOS - manually added to ensure mysql and postgres will always be include
 gem "mysql2", "~> 0.4.6", :platforms => [:mri, :mingw, :x64_mingw]
 gem "pg", "~> 0.18.1", :platforms => [:mri, :mingw, :x64_mingw]
+
 database_file = File.join(File.dirname(__FILE__), "config/database.yml")
 if File.exist?(database_file)
   database_config = YAML::load(ERB.new(IO.read(database_file)).result)
@@ -88,6 +91,7 @@ else
   warn("Please configure your config/database.yml first")
 end
 
+# NixOS - manually removed because I couldn't figure out how to get "bundle exec rails server webrick -e production" to ignore these groups
 #group :development do
 #  gem "rdoc", "~> 4.3"
 #  gem "yard"
