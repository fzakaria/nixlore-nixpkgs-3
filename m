From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemixer: init at 1.3.0-license
Date: Wed, 25 Oct 2017 08:29:44 +0000
Message-ID: <30644.rc146786083@nixpkgs.nixlore.dev>
In-Reply-To: <30644.patch.4936e3114132@nixpkgs.nixlore.dev>
References: <30644@nixpkgs.nixlore.dev> <30644.patch.4936e3114132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30644#discussion_r146786083
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/pulsemixer/default.nix b/pkgs/tools/audio/pulsemixer/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install pulsemixer $out/bin/
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace "$out/bin/pulsemixer" \
> +      --replace "libpulse.so.0" "$libpulseaudio/lib/libpulse.so.0"

You can use `${libpulseaudio}` to get the nix store path to libpulseaudio instead of making it available as an environment variable.
