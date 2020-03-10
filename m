From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Tue, 10 Mar 2020 23:58:11 +0000
Message-ID: <82291.rc390677413@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r390677413
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +
> +  buildInputs = [ alsaLib ladspaH libjack2 fftw zita-alsa-pcmi qt4 ];
> +
> +  # From Debian package
> +  # TODO fetch properly from source, if possible
> +  patches = [ ./Make-vocoder-module-compatible-to-C-11.patch ];

I don't think this was added to PR
```suggestion
  patches = [ ./Make-vocoder-module-compatible-to-C-11.patch ];
```
