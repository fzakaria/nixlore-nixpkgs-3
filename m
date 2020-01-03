From: "fourdragons" <fourdragons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage does not remove systemd-boot entries
Date: Fri, 03 Jan 2020 07:41:28 +0000
Message-ID: <51834.c570491754@nixpkgs.nixlore.dev>
In-Reply-To: <51834@nixpkgs.nixlore.dev>
References: <51834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51834#issuecomment-570491754
X-GitHub-Login: fourdragons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it! FINALLY! Here goes:

`sudo rm /nix/var/nix/profiles/system-profiles/<entries>` (There will be two for each)
`sudo nix-collect-garbage -d`
`sudo nixos-rebuild switch`
`sudo rm /boot/loader/entries/<entry>`
`shutdown -r now`

Voila!
