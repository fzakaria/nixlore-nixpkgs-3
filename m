From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Thu, 18 Jul 2019 01:46:22 +0000
Message-ID: <37857.c512631832@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-512631832
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codedmart Unstable unlikely to fix, because your printer is not new, so it should be supported by scanimage. Also nixpkgs is for non-Nixos (for nix installed in other OS), as it misses some of Nixos specifics.

I think the real issue is that hp tools can create a network link to scanner, this is what sane can't do - except you load the special "sane-extra-config.nix" like stated in wiki (I hope you did) and then add it into "configuration.nix".

Hm, I think I run some of hp tools (as user), try hp-diag, hp-setup, hp-scan, hp-doctor (hp-*), which create this link for sane.

As a temporary workaround till its known how to fix, one could cp desktop file locally and add uri manually, ie:
`$cp /run/current-system/sw/share/applications/simple-scan.desktop ~/.local/share/applications/`
then edit `~/.local/share/applications/` and add printer uri to Exec argument.

Devs have cherrypicked which fixes the enum problem, so 19.03 should get working hp tools really soon.

Also, try  `$ sudo scanimage --device "hpaio:/net/Photosmart_C4795?ip=192.168.1.172" -L`
