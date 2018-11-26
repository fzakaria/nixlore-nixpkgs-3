From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Mon, 26 Nov 2018 01:14:11 +0000
Message-ID: <50218.rc236101132@nixpkgs.nixlore.dev>
In-Reply-To: <50218.rc236068961@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.rc236068961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r236101132
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +    owner = "google";
> +    repo  = "gvisor";
> +    rev   = "d97ccfa346d23d99dcbe634a10fa5d81b089100d";
> +
> +    # NOTE: this is the output of the whole fixed-output derivation, so
> +    # `nix-prefetch-git` won't work to obtain this. The easiest way is to just
> +    # change it and see what breaks :)
> +    sha256 = "1bcnq7kazbf6l5j0g82x2lvg1nbp7z70klk139dxi0jkw0j8dh3r";

Ahhhhhhhh, I know what this is.  The fixed-output derivation has the paths to `bash` and `coreutils` as part of the derivation, so any change to those results in a new hash here too.  That's annoying :unamused: 

I think I can fix that by changing the `bash` calls to `/bin/sh`, and just dropping the test fixes since we're not running them anyway.
