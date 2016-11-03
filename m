From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: adding a space to time.timeZone breaks NixOS
Date: Thu, 03 Nov 2016 21:56:46 +0000
Message-ID: <20115.c258286329@nixpkgs.nixlore.dev>
In-Reply-To: <20115@nixpkgs.nixlore.dev>
References: <20115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20115#issuecomment-258286329
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like

``` patch
diff --git a/nixos/modules/config/timezone.nix b/nixos/modules/config/timezone.nix
index 39a4504..4ea75f2 100644
--- a/nixos/modules/config/timezone.nix
+++ b/nixos/modules/config/timezone.nix
@@ -41,9 +41,12 @@ in
     systemd.globalEnvironment.TZDIR = tzdir;

     environment.etc.localtime =
-      { source = "/etc/zoneinfo/${config.time.timeZone}";
-        mode = "direct-symlink";
-      };
+      let
+        tzFile = builtins.replaceStrings [" "] ["_"] config.time.timeZone;
+      in
+        { source = "/etc/zoneinfo/${tzFile}";
+          mode = "direct-symlink";
+        };

     environment.etc.zoneinfo.source = tzdir;
```

could help?

Alternatively adding an assert that triggers if `time.timeZone` contains a space. The example shows `_` being used: `example = "America/New_York";`
