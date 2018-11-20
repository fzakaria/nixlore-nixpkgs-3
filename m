From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Tue, 20 Nov 2018 21:11:53 +0000
Message-ID: <50849.rc235170459@nixpkgs.nixlore.dev>
In-Reply-To: <50849.rc235165110@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev> <50849.rc235165110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#discussion_r235170459
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -219,7 +219,9 @@ let
>          // optionalAttrs (config.documentation != []) {
>            Documentation = toString config.documentation; }
>          // optionalAttrs (config.onFailure != []) {
> -          OnFailure = toString config.onFailure;
> +          OnFailure = toString config.onFailure; }
> +        // optionalAttrs (config.startLimitIntervalSec != []) {

Thanks! It looks like the comparisons at https://github.com/NixOS/nixpkgs/blob/04b4ca37bd836aab790684c09319c05e7f3a84df/nixos/modules/system/boot/systemd.nix#L199 are against their defaults. Should they be changed to use isDefined?
