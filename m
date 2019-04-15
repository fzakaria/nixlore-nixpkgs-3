From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Mon, 15 Apr 2019 21:12:45 +0000
Message-ID: <59424.rc275546792@nixpkgs.nixlore.dev>
In-Reply-To: <59424.rc275157588@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.rc275157588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r275546792
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
> @@ -43,6 +56,15 @@ in {
>          '';
>        };
>  
> +      package = mkOption {

IIRC, the way this should be done is via [overlays or packageOverrides](https://github.com/NixOS/nixpkgs/issues/55366#issuecomment-461780866) (the latter being [discouraged](https://github.com/NixOS/nixpkgs/pull/43560))
