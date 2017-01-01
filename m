From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: listen on 127.0.0.1 by default
Date: Sun, 01 Jan 2017 12:41:17 +0000
Message-ID: <21505.rc94283486@nixpkgs.nixlore.dev>
In-Reply-To: <21505.patch.002f3c8760db@nixpkgs.nixlore.dev>
References: <21505@nixpkgs.nixlore.dev> <21505.patch.002f3c8760db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21505#discussion_r94283486
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -83,11 +83,11 @@ in {
> [...]
> -          default = "any";
> +          default = "127.0.0.1";
> +          example = "any";
>            description = ''
> -            This setting sets the address for the daemon to listen on. Careful attention
> -            should be paid if this is assigned to anything other then the default, any.
> -            This setting can deny access to control of the daemon.
> +            This setting sets the address for the daemon to listen on.

Nits: a "setting that sets" parses poorly for me. Also, it is unnecessary to state what the default is, as `default` is shown in the manual to begin with. Finally, I think `"any"` would render better if enclosed in `<literal></literal>`.

I'd rephrase as "Listening address" and trust the user to understand how to use it from the example and the default.
