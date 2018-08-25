From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Sat, 25 Aug 2018 18:02:18 +0000
Message-ID: <45580.rc212804842@nixpkgs.nixlore.dev>
In-Reply-To: <45580.rc212770655@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.rc212770655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212804842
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

i think it's the better we could do, if you've a better idea, tell me. I just need the PR merge to improve integration on navit gps navigation software. mbrola is really dead but we don't have many not too bad tts in foss.
