From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Mon, 01 Apr 2019 10:35:30 +0000
Message-ID: <58588.rc270806881@nixpkgs.nixlore.dev>
In-Reply-To: <58588.patch.c37aa79639cb@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev> <58588.patch.c37aa79639cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#discussion_r270806881
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -13,8 +13,13 @@
> [...]
>  , fetchpatch
>  , removeReferencesTo
> +, chromecastSupport ? true, protobuf, libmicrodns
>  }:
>  
> +# chromecastSupport requires TCP port 8010 to be open for it to work.
> +# If your firewall is enabled, make sure to have something like:
> +#   networking.firewall.allowedTCPPorts = [ 8010 ]

```suggestion
#   networking.firewall.allowedTCPPorts = [ 8010 ];
```
