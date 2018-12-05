From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 05 Dec 2018 10:50:53 +0000
Message-ID: <48803.rc239016814@nixpkgs.nixlore.dev>
In-Reply-To: <48803.patch.a3a6ad7a01e9@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.patch.a3a6ad7a01e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r239016814
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -22,16 +22,18 @@
> [...]
>  , # Allow a configuration attribute set to be passed in as an argument.
>    config ? {}
>  
>  , # List of overlays layers used to extend Nixpkgs.
>    overlays ? []
>  
> +, # List of overlays to apply to target packages only.
> +  crossOverlays ? []

This looks like a great improvement. As @Ericson2314 mentioned, this brings us much closer to `build` and `host` terminology. So what about changing this to `hostOverlays`, because then it can be applied to non-cross as well.
