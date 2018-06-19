From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Tue, 19 Jun 2018 05:30:45 +0000
Message-ID: <38767.rc196297914@nixpkgs.nixlore.dev>
In-Reply-To: <38767.patch.2ebfa1e6e805@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev> <38767.patch.2ebfa1e6e805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#discussion_r196297914
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
> @@ -1,81 +1,51 @@
> [...]
> -
> -in stdenv.mkDerivation rec {
> -  name = "plex-${version}";
> -  version = plexpkg.version;
> -  vsnHash = plexpkg.vsnHash;
> -  sha256 = plexpkg.sha256;
> +  name = "plexmediaserver-${version}";
> +  version = "1.9.6.4429-23901a099";

Only thing I noticed, this is a major step back in terms of version.

The latest publicly available release works fine.

```diff
diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 4ce1410e46a..247eb7ad737 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -2,11 +2,11 @@

let
  name = "plexmediaserver-${version}";
-  version = "1.9.6.4429-23901a099";
+  version = "1.13.2.5154-fd05be322";                                                                                                                                                       

  src = fetchurl {                                                                                                                                                                              url = "https://downloads.plex.tv/plex-media-server/${version}/${name}.x86_64.rpm";
-    sha256 = "0bmqf8b2d9h2h5q3n4ahs8y6a9aihj63rch7wd82rcr1l9xnqk9d";
+    sha256 = "09hy9xhhv17jbzplyls13xrzaxndlc278amp6k3w8q4j6wpsi6np";
  };                                                                                                                    
```
