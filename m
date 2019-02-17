From: "jmgrosen" <jmgrosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 07:27:33 +0000
Message-ID: <55923.rc257491530@nixpkgs.nixlore.dev>
In-Reply-To: <55923.rc257485589@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.rc257485589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257491530
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ++ stdenv.lib.optional withPulseAudio libpulseaudio;
> +
> +  meta = with stdenv.lib; {
> +    description = "An open source Spotify client running as a UNIX daemon.";
> +    homepage = https://github.com/Spotifyd/spotifyd;
> +    license = with licenses; [ gpl3 ];
> +    maintainers = [ maintainers.jmgrosen ];
> +    platforms = platforms.all;

I can't find anywhere that suggests `buildRustPackage` does this -- at the least, the example in the nixpkgs manual still has a meta section. I added (what I think should be) darwin support in my latest commit, so I think `platforms.all` is appropriate too.
