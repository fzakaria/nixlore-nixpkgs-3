From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Mon, 14 Oct 2019 14:39:01 +0000
Message-ID: <71127.rc334515118@nixpkgs.nixlore.dev>
In-Reply-To: <71127.rc334513717@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev> <71127.rc334513717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127#discussion_r334515118
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -7,7 +7,7 @@
>  , javaBindings ? true, jdk ? null # Almost doesn't affect closure size
>  , pythonBindings ? false, python3 ? null
>  , extensionPack ? null, fakeroot ? null
> -, pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
> +, pulseSupport ? false, libpulseaudio ? null

Right - if `config.pulseaudio` is false, we'd previously build a non-pulseaudio variant.

What about including `libpulseaudio` in `buildInputs` if `headless` is `true`? I doubt we save that much by building non-pulseaudio, but graphical virtualbox.
