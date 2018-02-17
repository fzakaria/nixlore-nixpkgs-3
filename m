From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apulse: 0.1.10 -> 0.1.11, add pressureaudio
Date: Sat, 17 Feb 2018 16:29:21 +0000
Message-ID: <35076.rc168926141@nixpkgs.nixlore.dev>
In-Reply-To: <35076.patch.2f4eb68241f3@nixpkgs.nixlore.dev>
References: <35076@nixpkgs.nixlore.dev> <35076.patch.2f4eb68241f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35076#discussion_r168926141
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/apulse/pressureaudio.nix b/pkgs/misc/apulse/pressureaudio.nix
> @@ -0,0 +1,81 @@
> [...]
> +    longDescription = ''
> +      apulse (${apulse.meta.homepage}) implements most of libpulseaudio
> +      API over pure ALSA in 5% LOC of the original PulseAudio.
> +
> +      But apulse is made to be used as a wrapper that substitutes its
> +      replacement libs into LD_LIBRARY_PATH. The problem with that is
> +      that you have to link against the original libpulseaudio, which
> +      means you have to build it (and risk executing it eventually).

Maybe remove this paragraph (and the last one)? As it is, `libpulseaudio` packages in Nix does not build any executables, and I am not sure there are any risks in failed attempts to connect by PA client library.
