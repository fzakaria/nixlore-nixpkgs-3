From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitlbee: use purple-2 as purple_plugin_path
Date: Tue, 30 Oct 2018 10:05:45 +0000
Message-ID: <49440.rc229242914@nixpkgs.nixlore.dev>
In-Reply-To: <49440.patch.9b2121bb7ce2@nixpkgs.nixlore.dev>
References: <49440@nixpkgs.nixlore.dev> <49440.patch.9b2121bb7ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49440#discussion_r229242914
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitlbee.nix b/nixos/modules/services/networking/bitlbee.nix
> @@ -33,7 +33,7 @@ let
>  
>    purple_plugin_path =
>      lib.concatMapStringsSep ":"
> -      (plugin: "${plugin}/lib/pidgin/")
> +      (plugin: "${plugin}/lib/purple-2/")

Does that work for all relevant plugins? For instance, `purple-matrix` and `purple-hangouts` use `lib/pidgin`. 
But I don't know if these are supposed to be used with bitlbee, I don't use it myself.
