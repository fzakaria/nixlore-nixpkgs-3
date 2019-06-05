From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sd-image: FAT free /boot
Date: Wed, 05 Jun 2019 02:16:21 +0000
Message-ID: <62462.c498912457@nixpkgs.nixlore.dev>
In-Reply-To: <62462@nixpkgs.nixlore.dev>
References: <62462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62462#issuecomment-498912457
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the only controversial change from the PR, it wasn't worth it in the end. Furthermore, the only advantage that it brought *still* is present by moving `/boot` off the FAT32 partition. It is possible to just remove the FAT32 partition to gain the couple MiB needed for the Rockchip blobby firmware that needs space up to 16MiB at the start of the disk.
