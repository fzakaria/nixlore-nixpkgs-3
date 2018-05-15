From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: gnu/stubs-soft.h: No such file or directory (Raspberry Pi 3, Raspbian)
Date: Tue, 15 May 2018 11:44:33 +0000
Message-ID: <40502.c389137477@nixpkgs.nixlore.dev>
In-Reply-To: <40502@nixpkgs.nixlore.dev>
References: <40502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40502#issuecomment-389137477
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt `nix-channel --update` gives an updated version yet, as it hasn't gone through the automatic builds and tests yet. What you can do instead is to clone this repo and do e.g.

````
nix-build /path/to/my/nixpkgs/clone -A hello
````
Incidentally, my unofficial ARM build farm (described at https://nixos.wiki/wiki/NixOS_on_ARM) seems to have built master successfully last night, so you can avoid building the entire world by adding this to `/etc/nix/nix.conf`:

````
substituters = http://nixos-arm.dezgeg.me/channel
trusted-public-keys = nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=% cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
````
