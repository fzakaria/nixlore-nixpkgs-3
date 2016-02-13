From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sat, 13 Feb 2016 00:47:09 +0000
Message-ID: <12203.c183547626@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-183547626
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to test hydra performance without fully configuring hydra, just try these 2 commands

`nix-build '<nixpkgs>' -A hydra`
`./result/bin/hydra-eval-jobs -I ~/nixpkgs/ ~/nixpkgs/pkgs/top-level/release.nix`

it will spit out a giant blob of json, chew up 4gig of ram, and write .drv files for every single package to the store

edit: and avoid doing it on btrfs, it appears to have overloaded the system by creating 30,000 files and just outright crashing the fs
