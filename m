From: "fourdragons" <fourdragons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-collect-garbage -d" should also cleanup boot entries
Date: Fri, 03 Jan 2020 07:32:59 +0000
Message-ID: <3542.c570490137@nixpkgs.nixlore.dev>
In-Reply-To: <3542@nixpkgs.nixlore.dev>
References: <3542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3542#issuecomment-570490137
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
