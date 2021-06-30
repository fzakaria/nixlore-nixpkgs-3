From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adding widevine CDM support for qutebrowser
Date: Wed, 30 Jun 2021 17:22:12 +0000
Message-ID: <46506.c871590790@nixpkgs.nixlore.dev>
In-Reply-To: <46506@nixpkgs.nixlore.dev>
References: <46506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46506#issuecomment-871590790
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry everyone, didn't realize this issue was open but I have a working widevine package defined here:
https://github.com/nrdxp/devos/blob/nrd/pkgs/applications/networking/browsers/widevine/default.nix

Flake users can build the package from `"github:nrdxp/devos#widevine-cdm"` or reference the overlay from `"github:nrdxp/devos#overlays.nixos/widevine-cdm"`

Meant to upstream it at some point but time got away from me. One can use a nix snippet like the following in their qutebrowser config to make use of it:
```nix
c.qt.args.append('widevine-path=${pkgs.widevine-cdm}/lib/libwidevinecdm.so')
```

I no longer have a netflix account to test, but the [bitmovin test](https://bitmovin.com/demos/drm) passes for me with this. In case this gets out of date you can get the latest widevine version number easily with:
```console
curl https://dl.google.com/widevine-cdm/versions.txt
```

Also, I don't mind if someone steals this and opens a PR if they can get to it before I do. :laughing: 

Would be nice to have a nixos option for this too, but I guess qutebrowser doesn't have a NixOS module yet. perhaps a `programs.qutebrowser` is in order to make configuration for it more declarative as well.
