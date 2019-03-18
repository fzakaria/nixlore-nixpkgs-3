From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk-wave-cleaner: init at 0.22-01
Date: Mon, 18 Mar 2019 23:26:57 +0000
Message-ID: <57870.rc266680324@nixpkgs.nixlore.dev>
In-Reply-To: <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
References: <57870@nixpkgs.nixlore.dev> <57870.patch.477ce3179001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57870#discussion_r266680324
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtk-wave-cleaner/default.nix b/pkgs/applications/audio/gtk-wave-cleaner/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  xdgSupport ? true, xdg_utils ? null
> +}:
> +assert pulseSupport || alsaSupport || (builtins.match ".*-darwin" stdenv.system != null);
> +assert pulseSupport -> libpulseaudio != null && pulseaudio != null;
> +assert alsaSupport  -> alsaLib != null;
> +assert cliSupport   -> perl != null;
> +assert xdgSupport   -> xdg_utils != null;
> +stdenv.mkDerivation rec {

```suggestion

stdenv.mkDerivation rec {
```
