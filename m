From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: 3.4 -> 3.5
Date: Wed, 04 Apr 2018 09:57:15 +0000
Message-ID: <38308.c378546283@nixpkgs.nixlore.dev>
In-Reply-To: <38308@nixpkgs.nixlore.dev>
References: <38308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38308#issuecomment-378546283
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build of `wineStaging` died with a timeout, the one you linked used too much memory.

for a workaround i could try:
- disabling `gstreamer` for `wineStaging`, which would probably remove the rustc dependency for now.
- set `wineStaging = winePackages.staging`, which would enable the same optional features as the stable `wine` package

(both in `all-packages.nix`)
@Infinisil any suggestions on what would be better? or just wait for a successful `rustc`-build?
