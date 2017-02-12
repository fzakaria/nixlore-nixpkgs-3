From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub.cfg not updated
Date: Sun, 12 Feb 2017 19:29:17 +0000
Message-ID: <22709.c279241788@nixpkgs.nixlore.dev>
In-Reply-To: <22709@nixpkgs.nixlore.dev>
References: <22709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22709#issuecomment-279241788
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, found the culprit. Grub is set to Grub 1 by this file I had included:

    /nix/store/3n177nfmq099mmq7d483hy83dk39914a-modules/virtualisation/xen-domU.nix

After adapting that file and setting the loader back to Grub 2 it now works.
I included above file because it was recommended on the wiki: 
https://nixos.org/wiki/NixOS_and_Xen
