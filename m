From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwc: init at 0.22-4
Date: Fri, 12 Jun 2020 08:36:00 +0000
Message-ID: <88975.rc439285249@nixpkgs.nixlore.dev>
In-Reply-To: <88975.patch.9ce3f7909d47@nixpkgs.nixlore.dev>
References: <88975@nixpkgs.nixlore.dev> <88975.patch.9ce3f7909d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88975#discussion_r439285249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gwc/default.nix b/pkgs/applications/audio/gwc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libpulseaudio
> +    gtk2
> +    hicolor-icon-theme
> +    libsndfile
> +    fftw
> +    perl
> +    xdg_utils
> +    vorbis-tools

Not sure how are these used but unless their paths are hardcoded by the build system, you will not see them at runtime. You would need to patch the files like here https://github.com/NixOS/nixpkgs/blob/c60e2bee7c514a422ebf74c766e9e18c936ad845/pkgs/applications/misc/orca/default.nix#L47-L55, or add them to `PATH` using `wrapProgram`.
