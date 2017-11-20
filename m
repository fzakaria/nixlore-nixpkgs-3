From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: use a stable URL that I maintain anyway
Date: Mon, 20 Nov 2017 13:43:23 +0000
Message-ID: <31862.rc151992747@nixpkgs.nixlore.dev>
In-Reply-To: <31862.rc151991989@nixpkgs.nixlore.dev>
References: <31862@nixpkgs.nixlore.dev> <31862.rc151991989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31862#discussion_r151992747
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/dns-root-data/default.nix b/pkgs/data/misc/dns-root-data/default.nix
> @@ -3,7 +3,13 @@
>  let
>  
>    rootHints = fetchurl {
> -    url = "https://www.internic.net/domain/named.root";
> +    # Original source https://www.internic.net/domain/named.root
> +    # occasionally suffers from pointless hash changes,

The last one was pointless: https://github.com/NixOS/nixpkgs/pull/31855#issuecomment-345683448
