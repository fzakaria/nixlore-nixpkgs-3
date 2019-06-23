From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Sun, 23 Jun 2019 13:35:19 +0000
Message-ID: <63622.c504752959@nixpkgs.nixlore.dev>
In-Reply-To: <63622@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#issuecomment-504752959
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I do understand what you mean now!

I'd also apply this:
```diff
--- i/nixos/modules/services/misc/zoneminder.nix
+++ w/nixos/modules/services/misc/zoneminder.nix
@@ -147,6 +147,7 @@ in {
           default = "zmuser";
           description = ''
             Username for accessing the database.
+            Not used if <literal>createLocally</literal> is set.
           '';
         };
 
@@ -155,6 +156,7 @@ in {
           default = "zmpass";
           description = ''
             Username for accessing the database.
+            Not used if <literal>createLocally</literal> is set.
           '';
         };
       };
@@ -208,7 +210,7 @@ in {
         package = lib.mkDefault pkgs.mariadb;
         ensureDatabases = [ cfg.database.name ];
         ensureUsers = [{
-          name = cfg.database.username;
+          name = user;
           ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
         }];
       };
```
Because when used locally the Linux user is used for socket authentication as seen in this line:
```
     ZM_DB_USER=${if cfg.database.createLocally then user else cfg.database.username}
```
Also the nginx config validator issues a warning on `location /cache {` that there should be a trailing slash.
You, @aanderse seem to have a lot of experience with nginx. Could adding a slash there have negative consequences?

I built and am running these changes and it looks okay. I have never really fully used this service so I'm not sure if everything is working. I just discovered the issue while trying to make it run for a friend.
