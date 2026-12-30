From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant -w from ldflags
Date: Wed, 30 Dec 2026 00:13:41 +0000
Message-ID: <601119.rc5092687792@nixpkgs.nixlore.dev>
In-Reply-To: <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev> <601119.patch.8263e5c0b79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119#discussion_r5092687792
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230001341.BR4N9vRaajTGuZFUUbjbacILrEZrLuuon-2rVaSwf-E@z>

> diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
> @@ -76,10 +76,9 @@ buildGo127Module (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"
>      "-X 'github.com/caddyserver/caddy/v2.CustomVersion=FrankenPHP ${finalAttrs.version} PHP ${phpUnwrapped.version} Caddy'"
> -    # pie mode is only available with pkgsMusl, it also automatically add -buildmode=pie to $GOFLAGS
>    ]
> +  # pie mode is only available with pkgsMusl, it also automatically add -buildmode=pie to $GOFLAGS ]

```suggestion
  # pie mode is only available with pkgsMusl, it also automatically add -buildmode=pie to $GOFLAGS
```
