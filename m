From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Mon, 05 Mar 2018 15:07:41 +0000
Message-ID: <33132.rc172216405@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc172053777@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc172053777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r172216405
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

Good idea, I would like to be able to pick plugins like for vim or something.
Bad thing is that some of the plugins need the Rack repo as well.
I don't think a vcvrack without modules makes any sense. I think the vcvrack (withoutPlugins) should at least deliver the default repos.
I would like to deliver all the other modules as separate plugins. Something like
```
nixos.vcvrack
nixos.vcvrackPlugins.AS
nixos.vcvrackPlugins.Vult
...
````
what do you think ?
