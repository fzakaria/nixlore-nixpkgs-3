From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS AMI executes user data on restart
Date: Sun, 26 Jul 2020 22:46:59 +0000
Message-ID: <41826.c664049988@nixpkgs.nixlore.dev>
In-Reply-To: <41826@nixpkgs.nixlore.dev>
References: <41826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41826#issuecomment-664049988
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that this is still an issue, by doing the following:

1. Launched the NixOS AMI in us-east-1, setting the hostname in the instance userdata.
2. ssh'd into the instance and edited /etc/nixos/configuration.nix to have a different hostname.
3. Rebooted the instance.
4. ssh'd back in, and observed that the hostname was unchanged. Moreover, /etc/nixos/configuration.nix was replaced with the one from the instance's userdata.
