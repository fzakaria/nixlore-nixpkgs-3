From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Sat, 25 Aug 2018 22:25:44 +0000
Message-ID: <45580.rc212810438@nixpkgs.nixlore.dev>
In-Reply-To: <45580.rc212770655@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.rc212770655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212810438
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +		mkdir -p $out/lib/
> +		cp libstrongexit.so $out/lib/
> +		wrapProgram $out/bin/mbrola \
> +		--prefix LD_PRELOAD : "$out/lib/libstrongexit.so"
> +
> +		for voice in ??[0-9]; do
> +		cp -a $voice $out/share/mbrola/voices

sorry, i don't understand why it's so important since we won't have /usr/share something hard coded like that. you choose i fix and we merge and i can continue the real stuff. no one since 2013 have took the time to make that available, that's not critical stuff we have to be very clear. That's not glibc 2.27 broken my locale and no one care about remove the bad derivation. that's an old dead project i'd like to have support for espeak because foss have no real good tts yet.
