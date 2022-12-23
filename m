From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wantedBy not working when used from upstream systemd units
Date: Fri, 23 Dec 2022 15:39:52 +0000
Message-ID: <81138.c1364052662@nixpkgs.nixlore.dev>
In-Reply-To: <81138@nixpkgs.nixlore.dev>
References: <81138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81138#issuecomment-1364052662
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse When [building the `generateUnits` derivation](https://github.com/NixOS/nixpkgs/blob/206a5eb017c6774f5177ae08f129e0765e24071a/nixos/lib/systemd-lib.nix#L125), we could do something along the lines of `for x in ${units}; do systemctl enable --root=$out $x; done`. The `--root` arg makes it operate on a different root tree and not on any running daemon, so all it will do is create necessary symlinks and implement the `[Install]` section.
