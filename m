From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 23:44:44 +0000
Message-ID: <581672.rc5104261897@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5103504007@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5103504007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5104261897
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230234444.JeCWjFqpxktBbFbZ3acOwZvwAPn8pskpTLg7cUekwM4@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,221 @@
> [...]
>  {
>    options = {
>      services.unpackerr = {
>        enable = mkEnableOption "Unpackerr";
>  
>        settings = mkOption {
> -        type = configFormat.type;
> +        type = submodule {

I'm never a fan of merging, because then you have to worry about precedence, permissions, persistence, etc. Cleaner to lean into the app's own config layering if possible IMO.

I think you've convinced me. I'll go ahead and update to flat env vars in a minute here.
