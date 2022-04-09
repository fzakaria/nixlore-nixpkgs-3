From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Sat, 09 Apr 2022 04:39:35 +0000
Message-ID: <32279.c1093682970@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1093682970
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is a bad interaction between nixos stable (21.11) and the parts of nixos unstable (master) from using an override for the unstable version of bcachefs pulls.
I do need to do ``keyctl link @u @s`` in the usb installation environment to get it to work, however.
