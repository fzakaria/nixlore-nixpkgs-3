From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grandorgue: init at 0.3.1-r2333
Date: Tue, 24 Mar 2020 13:30:25 +0000
Message-ID: <76824.rc397152174@nixpkgs.nixlore.dev>
In-Reply-To: <76824.rc397137609@nixpkgs.nixlore.dev>
References: <76824@nixpkgs.nixlore.dev> <76824.rc397137609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76824#discussion_r397152174
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/grandorgue/default.nix b/pkgs/applications/audio/grandorgue/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-DRTAUDIO_USE_JACK=OFF"
> +    "-DRTMIDI_USE_JACK=OFF"
> +  ] ++ lib.optional (!includeDemo) "-DINSTALL_DEMO=OFF";
> +
> +  meta = {
> +    description = "Virtual Pipe Organ Software";
> +    homepage = "https://sourceforge.net/projects/ourorgan";
> +    license = stdenv.lib.licenses.gpl2Plus;

Don't know where I got the 2 plus, fixing it right now. Thanks for reviewing and finding this :)
