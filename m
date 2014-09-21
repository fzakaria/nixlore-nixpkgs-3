From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: add network.{host,port} options
Date: Sun, 21 Sep 2014 05:50:07 +0000
Message-ID: <4084.c56290038@nixpkgs.nixlore.dev>
In-Reply-To: <4084@nixpkgs.nixlore.dev>
References: <4084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4084#issuecomment-56290038
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build, try:

``` diff
diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 47b2bd1..e6b525c 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -19,7 +19,7 @@ let
     ${if cfg.network.host != "any" then
    "bind_to_address     ${cfg.network.host}" else ""}
     ${if cfg.network.port != 6600 then
-   "port                ${cfg.network.port.toString()}" else ""}
+   "port                ${toString cfg.network.port}" else ""}
     ${cfg.extraConfig}
   '';
```
