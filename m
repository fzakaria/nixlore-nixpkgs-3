From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Mon, 12 Feb 2018 21:36:00 +0000
Message-ID: <34796.c365070156@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-365070156
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So first steps would be a extpack derivation, probably while introducing a `virtualbox-puel` license with `free = false` attribute.

Afterwards, this can be used as an input for the virtualbox derivation, so unattended installation would be possible if `nixpkgs.config.allowUnfree` is set explicitly (but each user would still download by himself, as we don't build unfree on hydra).

Regarding avoiding to compile virtualbox again when enabling extpack:
The [current method](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virtualbox/default.nix#L174) installs the extpack somewhere inside  `$out` of virtualbox, which of course would be read-only if the virtualbox package was already built.

I'm not sure if its possible to specify a searchpath to virtualbox, to discover extpacks at runtime. 

In case thats possible, we could load the extpack similar to what is done for flash inside the [firefox wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L69)
