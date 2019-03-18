From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Mon, 18 Mar 2019 06:35:42 +0000
Message-ID: <22014.c473787326@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-473787326
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldir ahh nice. I also was at the point that the symbols are missing and added a patch to solve this :D After that I realised that the upstream kernel does not contain the stuff in dtb that I need. So, I switched to the rpi kernel. This one contains the symbols and the other stuff that is required. The overlay is still not loaded by the bootloader. So, I currently switched to use dtmerge to merge the overlay and the kernel dtb and putting the resulting dtb into the boot partition.
