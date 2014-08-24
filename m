From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Fixed to include/use modprobe config files
Date: Sun, 24 Aug 2014 15:22:00 +0000
Message-ID: <3505.c53196805@nixpkgs.nixlore.dev>
In-Reply-To: <3505@nixpkgs.nixlore.dev>
References: <3505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3505#issuecomment-53196805
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question is also why the firmware derivation depends on the linux kernel at
runtime:

```
$ grep -nR 3.12.26 /nix/store/k2ymjp35lna6sjsxbwxzv2a3670cdqlk-firmware
$ nix-store --dump /nix/store/kx93rra8y3xad2ar5szfkd8l4g0yll9s-firmware-linux-nonfree-0.41/|grep linux-3.12.26
$
```
