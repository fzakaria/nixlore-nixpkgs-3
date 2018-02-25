From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add dataDir option
Date: Sun, 25 Feb 2018 13:44:59 +0000
Message-ID: <35540.rc170453553@nixpkgs.nixlore.dev>
In-Reply-To: <35540.patch.da0d428745d7@nixpkgs.nixlore.dev>
References: <35540@nixpkgs.nixlore.dev> <35540.patch.da0d428745d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35540#discussion_r170453553
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -247,6 +247,12 @@ in
>          description = "Additional prosody configuration";
>        };
>  
> +      dataDir = mkOption {
> +        type = types.string;

This should be `types.path`.
