From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: use a stable URL that I maintain anyway
Date: Mon, 20 Nov 2017 13:47:32 +0000
Message-ID: <31862.rc151993799@nixpkgs.nixlore.dev>
In-Reply-To: <31862.rc151991989@nixpkgs.nixlore.dev>
References: <31862@nixpkgs.nixlore.dev> <31862.rc151991989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31862#discussion_r151993799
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

And there was another on Oct 23, as discussed on https://lists.dns-oarc.net/pipermail/dns-operations/2017-October/016865.html  DNS will also work perfectly OK if a few root IPs are incorrect, so even in cases where real changes happen, some people may choose to remain on the old version to avoid rebuilds.
