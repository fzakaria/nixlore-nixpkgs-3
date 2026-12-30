From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 22:21:12 +0000
Message-ID: <581672.rc5103663709@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5103504007@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5103504007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5103663709
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230222112.fCGQmowX5cW1ta0FeVMK8J_BJnNXgDltmsBVGhv4Gv4@z>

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

It's certainly not critical, and I'd be very happy to cut out the translation code! I just didn't want to break anyone's config too too badly. But I guess if we were ever to break them, then now would be the time.

The main downside I can see is that the settings would be flat instead of prettier nested attributes. And I guess we would drop list support and require that users just write explicit indices too? Probably a reasonable tradeoff though for simpler maintenance, particularly if that's the more common nixpkgs pattern.
