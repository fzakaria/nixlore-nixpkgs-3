From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: encrypt swap partitions by default
Date: Thu, 08 Sep 2016 18:35:53 +0000
Message-ID: <18443.c245695539@nixpkgs.nixlore.dev>
In-Reply-To: <18443@nixpkgs.nixlore.dev>
References: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443#issuecomment-245695539
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this, because first of all this breaks hibernation and second, I'd only make it default if we have _sufficient_ NixOS VM test(s) for that. For example which configuration gets generated if you already use LVM or dmcrypt? For these configurations you usually have (or at least _should_ have) an encrypted swap device that's using either a derived or a different keyslot for the swap device which you can use to unlock the machine after hibernation.
