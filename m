From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 06 Mar 2018 01:59:30 +0000
Message-ID: <33132.rc172389299@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc172053777@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc172053777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r172389299
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +  curl, glew, glfw, gnome2, jansson, libsamplerate, libzip,
> +  pkgconfig, rtaudio, rtmidi,
> +  ... }:
> +
> +with stdenv.lib;
> +
> +let
> +  plugins = {

> How would vcvrack find the installed plugins? So far I have not found an easy way to compile plugins separate from vcvrack.

I did not accomplish that task (of course).
But I thought of links. (of course we can't change the vcvrack, but maybe we use `/etc/` or something) 

something like `${pkgs.vcvrack}/usr/share/vcvrack/plugins -> /etc/vcvrack/plugins` and
than every plugin (e.g. AS plugin) creates `/etc/vcvrack/AS -> ${pkgs.vcvrackPlugins.AS}/usr/share/vcvrack/plugins/AS`
