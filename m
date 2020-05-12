From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config interacts badly with swapDevices.*.randomEncryption.enable=true
Date: Tue, 12 May 2020 00:57:24 +0000
Message-ID: <86353.c627044919@nixpkgs.nixlore.dev>
In-Reply-To: <86353@nixpkgs.nixlore.dev>
References: <86353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86353#issuecomment-627044919
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 Sounds good as far as I can tell.

I still think it would be simpler to put filesystems and swap in `configuration.nix` rather than `hardware-configuration.nix`, so that `nixos-generate-config` just doesn't touch that stuff after the initial install. But maybe there's a reason I'm not thinking of for having it the way it is.
