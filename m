From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Sat, 07 Mar 2020 20:08:43 +0000
Message-ID: <81833.c596133040@nixpkgs.nixlore.dev>
In-Reply-To: <81833@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#issuecomment-596133040
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@probonopd : in order to make binaries working on an appimage, we have often to patchelf/patchshebang them with our nixos tools. To use the autopatch* , we have to move them in the right directories so we change the structure of the appimage anyway. I first remove the need to use the packer in a previous PR, then in this, i turn some nix to make easily the fixing of an appimage. 

Edit : here i don't yet make any change to how the stuff runs currently. I try to keep really mirrored features exept removing /squashfs-root/ in appimage-run cache directories allowing by unsquashfs instead of packer extract feature option.
