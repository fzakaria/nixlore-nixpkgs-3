From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 04 Dec 2017 18:07:38 +0000
Message-ID: <24986.c349050740@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-349050740
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for whatever reason adding the ```let  hunspell = hunspellWithDicts [hunspellDicts.en-us]; in``` breaks the build causing a pkg-config build error: 

> setup.py: pkg-config returned exit code 1
found dconf version 0.26.0
setup.py: sdist needs libgtk-3-dev, libxtst-dev, libxkbfile-dev, libdconf-dev, libcanberra-dev, libhunspell-dev and libudev-dev
builder for ‘/nix/store/ch56jirj3d5y58xbib6z8mmr2xasz2sx-onboard-1.4.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/qwjffv4ml4ysc7rd0602g37vlcp8f5rc-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m2nc8b31w2s60f99vhmqp7q6cjgjysdg-nixos-system-nixos-17.09.2267.de7eae5d1f3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/m2nc8b31w2s60f99vhmqp7q6cjgjysdg-nixos-system-nixos-17.09.2267.de7eae5d1f3.drv’ failed
