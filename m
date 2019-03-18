From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Mon, 18 Mar 2019 23:26:46 +0000
Message-ID: <57870.rc266680280@nixpkgs.nixlore.dev>
In-Reply-To: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev> <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#discussion_r266680280
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  stdenv, gnumake, autoconf, automake, pkgconfig, # Building
> +  libsndfile, gtk2, fftw, # Required stuff
> +  pulseSupport ? stdenv.config.pulseaudio or false, alsaSupport ? true, # Arguments 
> +  libpulseaudio ? null, pulseaudio ? null, alsaLib ? null, # One of those is used
> +  cliSupport ? true, perl ? null,
> +  xdgSupport ? true, xdg_utils ? null
> +}:
> +assert pulseSupport || alsaSupport || (builtins.match ".*-darwin" stdenv.system != null);

```suggestion

assert pulseSupport || alsaSupport || (builtins.match ".*-darwin" stdenv.system != null);
```
