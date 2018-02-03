From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Sat, 03 Feb 2018 20:36:53 +0000
Message-ID: <34508.c362852280@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-362852280
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK there is no good work around for that issue but assuming that is indeed the cause your options, as I understand it, are:

- perform the installation using a minimal configuration, once the new system boots `nixos-rebuild switch` it with your full configuration..
- assuming the full system configuration you are building may fit into memory (not sure how one would check it) remount the `/nix/.rw-store` so that it uses more RAM (by default it uses 50% I think). I think the right incantation to do that would be something like `mount -o remount,size=7G /nix/.rw-store`. You might be able to add swap to make it bigger than what would fit into RAM but I'm non 100% sure on that.
