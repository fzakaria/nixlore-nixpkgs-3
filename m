From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Wed, 21 Nov 2018 13:20:10 +0000
Message-ID: <50849.rc235383311@nixpkgs.nixlore.dev>
In-Reply-To: <50849.rc235165110@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev> <50849.rc235165110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#discussion_r235383311
X-GitHub-Login: infinisil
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

I'm actually not sure now what would be better

| Property | Comparing with default | Using `isDefined` | Importance (subjective) |
| --- | --- | --- | --- |
| Defining as default doesn't trigger generation | Yes | No | 2 |
| Is usually done | Yes | No | 5 |
| Can use value without having set it (getting an empty list makes sense and is useful) | Yes | No | 10 |
| No need to duplicate upstream defaults | No | Yes | 10 |
| Reflects the fact that set values have an influence, unset ones don't | No | Yes | 3 |

Both have advantages and disadvantages. Assigning some subjective importances to these properties, it's 17 vs. 13. The fact that we don't need to duplicate upstream defaults is a pretty good seller for me, but this also means we can't use these config values without having set them, which can be very useful.

After this consideration, I think it would be better to compare everything with the default value instead, so you could change it back again to the original way and use the upstream default is the options default. Now maybe other people have different opinions, but this is mine :)
