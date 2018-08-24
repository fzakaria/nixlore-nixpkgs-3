From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Fri, 24 Aug 2018 22:40:44 +0000
Message-ID: <45580.rc212770655@nixpkgs.nixlore.dev>
In-Reply-To: <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212770655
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

Is this a normal location? The [espeak code](https://github.com/espeak-ng/espeak-ng/blob/f387fd804aa0b6ad4e4311370c91cbf5e6de3c19/src/libespeak-ng/synth_mbrola.c#L91) suggests a different ones (though, it looks like there is no single standard).
