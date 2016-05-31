From: "alanorth" <alanorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update postgresql
Date: Tue, 31 May 2016 19:28:12 +0000
Message-ID: <15863.c222794317@nixpkgs.nixlore.dev>
In-Reply-To: <15863@nixpkgs.nixlore.dev>
References: <15863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15863#issuecomment-222794317
X-GitHub-Login: alanorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[PostgreSQL 9.3.13 has been out](https://www.postgresql.org/docs/9.3/static/release-9-3-13.html) for a few weeks. I came to submit a pull request but saw this one. This is what I have built locally (on Mac OS X):

```
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index bd7b8fd..df44d78 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -86,9 +86,9 @@ in {
   };

   postgresql93 = common {
-    version = "9.3.11";
+    version = "9.3.13";
     psqlSchema = "9.3";
-    sha256 = "08ba951nfiy516flaw352shj1zslxg4ryx3w5k0adls1r682l8ix";
+    sha256 = "0ax7cb1lknzz4105spi8k71n71rb4jp00d2kscasifgxkg9f2i2m";
   };

   postgresql94 = common {
```

I don't use any other PostgreSQL versions so I haven't tested anything other than 9.3.x.
