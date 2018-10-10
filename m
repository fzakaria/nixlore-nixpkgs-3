From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Wed, 10 Oct 2018 14:09:43 +0000
Message-ID: <38767.c428586805@nixpkgs.nixlore.dev>
In-Reply-To: <38767@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#issuecomment-428586805
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens diff between my branch and yours. Why?

```
--- a/nixos/modules/services/misc/plex.nix
+++ b/nixos/modules/services/misc/plex.nix
@@ -56,12 +56,12 @@ in
     };

     users.users.plex = {
+      createHome = true;
       group = "plex";
+      home = cfg.dataDir;
       uid = config.ids.uids.plex;
     };

-    users.groups.plex = {
-      gid = config.ids.gids.plex;
-    };
+    users.groups.plex.gid = config.ids.gids.plex;
   };
 }
```
