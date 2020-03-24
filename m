From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grandorgue: init at 0.3.1-r2333
Date: Tue, 24 Mar 2020 13:08:17 +0000
Message-ID: <76824.rc397137609@nixpkgs.nixlore.dev>
In-Reply-To: <76824.patch.5016a7612abd@nixpkgs.nixlore.dev>
References: <76824@nixpkgs.nixlore.dev> <76824.patch.5016a7612abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76824#discussion_r397137609
X-GitHub-Login: grahamc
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

It looks like it is licensed gpl2 only, not gpl2Plus?
