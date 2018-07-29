From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] jetbrains.editors: 2018.1.x -> 2018.2 (upgrade using the script)
Date: Sun, 29 Jul 2018 14:34:54 +0000
Message-ID: <44118.c408681915@nixpkgs.nixlore.dev>
In-Reply-To: <44118@nixpkgs.nixlore.dev>
References: <44118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44118#issuecomment-408681915
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RubyMine user here. This update is missing 2018.2. It looks like the `default.nix` drives the update script with "channels", some of which lock the major version (probably working around upstream's `updates.xml`).

```
261:    update-channel = "DataGrip 2018.1";
313:    update-channel = "PhpStorm 2018.1";
352:    update-channel = "Rider 2018.1.2";
365:    update-channel = "RubyMine 2018.1";
```

All of the above, excluding Rider, have 2018.2 channels. The following patch (on top of your branch) will let the script update the remaining packages.

```diff
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index b28b4745464..7169c96ae83 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -270,7 +270,7 @@ in
       sha256 = "0jqkqiml7v1m9hkcjwmx866vrn5myxcg4zqzyghviyx5i7jrvx3c"; /* updated by script */
     };
     wmClass = "jetbrains-datagrip";
-    update-channel = "DataGrip 2018.1";
+    update-channel = "DataGrip 2018.2";
   };
 
   goland = buildGoland rec {
@@ -322,7 +322,7 @@ in
       sha256 = "0v07sfg7ywawk6wb52zhr3753hscpxw3m53ppgw4n50dcdwx0kdn"; /* updated by script */
     };
     wmClass = "jetbrains-phpstorm";
-    update-channel = "PhpStorm 2018.1";
+    update-channel = "PhpStorm 2018.2";
   };
 
   pycharm-community = buildPycharm rec {
@@ -374,7 +374,7 @@ in
       sha256 = "0pjmr6g4wcqgxci4f3a4n6x1dqyabhzw886l7faj33nwdk9i2gv3"; /* updated by script */
     };
     wmClass = "jetbrains-rubymine";
-    update-channel = "RubyMine 2018.1";
+    update-channel = "RubyMine 2018.2";
   };
 
   webstorm = buildWebStorm rec {
```
