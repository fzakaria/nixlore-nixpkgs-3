From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 17:01:32 +0000
Message-ID: <72970.c1126979061@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126979061
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing it's failing in this block, likely due to it not being able to check the RAID device. https://github.com/NixOS/nixpkgs/blob/34e4df55664c24df350f59adba8c7a042dece61e/nixos/modules/system/boot/stage-1-init.sh#L85-L113
I don't know why it can't just time out and then mount anyway though, that's confusing.
