From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paulstretch: init at version 2.2-2
Date: Fri, 22 Mar 2019 19:52:58 +0000
Message-ID: <57589.rc268317807@nixpkgs.nixlore.dev>
In-Reply-To: <57589.patch.b2ad47046223@nixpkgs.nixlore.dev>
References: <57589@nixpkgs.nixlore.dev> <57589.patch.b2ad47046223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57589#discussion_r268317807
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/paulstretch/default.nix b/pkgs/applications/audio/paulstretch/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, minixml
> +, pkgconfig
> +, libmad
> +, libjack2
> +, portaudio
> +, libsamplerate
> +}:
> +with (import <nixpkgs> {});

Definitely shouldn't do this. Everything you need should be passed via arguments (the `{ ... }:` construction just above).
