From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Wed, 11 Mar 2020 01:14:40 +0000
Message-ID: <82291.rc390696743@nixpkgs.nixlore.dev>
In-Reply-To: <82291.rc390677277@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.rc390677277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r390696743
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # From Debian package
> +  # TODO fetch properly from source, if possible
> +  patches = [ ./Make-vocoder-module-compatible-to-C-11.patch ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Realtime modular synthesizer for ALSA";
> +    homepage = http://alsamodular.sourceforge.net;

I assume we generally only want the quotes when interpolating then.
