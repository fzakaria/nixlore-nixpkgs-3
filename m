From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smokeping module: fix missing js, broken alerts
Date: Sun, 09 Oct 2016 00:24:51 +0000
Message-ID: <19367.rc82512126@nixpkgs.nixlore.dev>
In-Reply-To: <19367.patch.74558c88fb52@nixpkgs.nixlore.dev>
References: <19367@nixpkgs.nixlore.dev> <19367.patch.74558c88fb52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19367#discussion_r82512126
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -85,6 +101,12 @@ in
>          example = "somewhere.example.com";
>          description = "DNS name for the urls generated in the cgi.";
>        };
> +      linkStyle = mkOption {
> +        type = types.enum ["original" "absolute" "relative"];
> +        default = "relative";
> +        example = "somewhere.example.com";

I think `example` and `type` are incompatible
