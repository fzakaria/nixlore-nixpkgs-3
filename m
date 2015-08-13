From: "ariscn" <ariscn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 13 Aug 2015 01:03:21 +0000
Message-ID: <9215.c130493960@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-130493960
X-GitHub-Login: ariscn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to install Nix on OS X (10.10.4, which is current), but it's failing in a few weird ways.

When running `nix-channel --update`, it looks like it's unable to get http://nixos.org/releases/nixpkgs/nixpkgs-15.07pre66767.dec8f59//nixexprs.tar.xz, as the curl output on screen shows 0s. However, I can curl that file directly.

When running `nix-env -qas`, it loops forever with: `download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/qn2ajs1h9np6avqgv2cv5dwp7b8jf0hv.narinfo’ after 5 seconds...`

I've tried Nix 1.9, as well as the master tarball from Hydra.
