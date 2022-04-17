From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 17 Apr 2022 18:24:36 +0000
Message-ID: <71283.c1100928205@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-1100928205
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffreyBenjaminBrown, thank you!

As for getting and starting Tidal, I've come to:
```console
$ nix-shell -p "haskellPackages.ghcWithPackages (pkgs: with pkgs; [ tidal ])" --run "ghci -ghci-script vim-tidal/Tidal.ghci"
```

where `vim-tidal/Tidal.ghci` script is from [vim-tidal repository](https://github.com/tidalcycles/vim-tidal/blob/master/Tidal.ghci). Though, not sure if it is compatible with `sc3-plugins` as I'm new to this.
