From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Sat, 25 Aug 2018 21:20:15 +0000
Message-ID: <45580.rc212809300@nixpkgs.nixlore.dev>
In-Reply-To: <45580.rc212770655@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.rc212770655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212809300
X-GitHub-Login: jtojnar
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

Debian seems to install them to `share/mbrola/$lang/$lang`[¹](https://packages.debian.org/wheezy/all/mbrola-fr1/filelist), which does not seem particularly elegant. I like the `share/mbrola/voices/$lang` but we should coordinate with espeak-ng, if they add `--with-mbrola-voices-directory` configure flag.
