From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 15:10:31 +0000
Message-ID: <6662.c86075336@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-86075336
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder, this is the logic I want to put _somewhere_: 
1. Fetch a file (`amazon-init.nix`) from userdata
2. `nixos-rebuild switch`

I have a bit of a conundrum:
- if I stick the logic in a systemd service (like where `ec2-data.nix` puts its current userdata processor), running `nixos-rebuild switch` kills the service running `nixos-rebuild`.
- if I stick the logic in an activation script, I don't have the issue above but (I think) networking isn't active yet, so I can't get the userdata or pull in any dependencies

It seems like what I need is some notion of a "fire-and-forget" systemd service that can depend on `ip-up` and also run `nixos-rebuild` without killing itself. I haven't used systemd much but I'm wondering if I can somehow detach or `nohup` the actual `nixos-rebuild` call from within it.

As always, I'm open to ideas or suggestions to save myself from going down the wrong path!
