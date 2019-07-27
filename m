From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Sat, 27 Jul 2019 03:57:36 +0000
Message-ID: <65040.rc307951939@nixpkgs.nixlore.dev>
In-Reply-To: <65040.rc305140530@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev> <65040.rc305140530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#discussion_r307951939
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -172,7 +172,7 @@ in
>  
>        webInterface = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

> Since cupsd runs as root and isn't sandboxed and doesn't drop privileges, that web interface would be very interesting to any local attacker who wants to gain root.

I believe in nixos cupsd has its own user group?

Interesting that it's disabled default on darwin
* https://github.com/apple/cups/blob/58b64dbba8d459b79bbc30302ce461276b0628dc/config-scripts/cups-defaults.m4#L430

At any rate, I don't think we should block this PR on whether or not the `WebInterface` should be locked down in some manner if left enabled. I'm guessing that's enabled on other distros because they didn't bother to change the default for any particular reason.
