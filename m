From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd doesn't set the password in the installer.
Date: Mon, 20 Apr 2015 22:02:59 +0000
Message-ID: <7489.c94579953@nixpkgs.nixlore.dev>
In-Reply-To: <7489@nixpkgs.nixlore.dev>
References: <7489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7489#issuecomment-94579953
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `passwd` ran at installer level sets the password for live cd. If you want to set password for your installing system it should be done via `nixos-install --chroot`. We should probably loop until password is specified or tell the user how to set the password.
