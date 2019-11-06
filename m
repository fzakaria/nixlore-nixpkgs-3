From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub from release-19.09 fails to load on Dell XPS 7390 Developer Edition; grub from master works
Date: Wed, 06 Nov 2019 20:57:47 +0000
Message-ID: <72936.c550497250@nixpkgs.nixlore.dev>
In-Reply-To: <72936@nixpkgs.nixlore.dev>
References: <72936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72936#issuecomment-550497250
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: it looks like Grub 2.04 works but 2.02 doesn't.

Details:

* I tried my workaround with grub installed using `nix-build -A grub2_efi` using two different nixpkgs revisions. With the 19.09 channel, git revision c5aabb0d603, it hangs, and `grub-mkimage --version` shows 2.02. With master, git revision 2e52f98dd, it works, and the version is 2.04.

* Note: Instead of telling the BIOS to boot from the .efi file I generated, I'm using the chainloader command from the oem Ubuntu grub, since it's a bit faster. It seems to have the same effect as telling the BIOS to boot to it directly.
