From: "clonejo" <clonejo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Wed, 05 Apr 2023 16:42:41 +0000
Message-ID: <32279.c1497806326@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1497806326
X-GitHub-Login: clonejo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue for me, i am running into this while trying to do a manual install with a freshly built unstable boot image. @Madouura's workaround worked out, luckily:
```
env -f '<nixpkgs>' -iA keyutils
keyctl link @u @s
bcachefs unlock …
mount …
nixos-install
reboot
# profit :)
```
