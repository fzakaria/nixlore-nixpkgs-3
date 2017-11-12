From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-disk-image: add compressed option to compress qcow2 images
Date: Sun, 12 Nov 2017 01:20:30 +0000
Message-ID: <31535.c343706632@nixpkgs.nixlore.dev>
In-Reply-To: <31535@nixpkgs.nixlore.dev>
References: <31535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31535#issuecomment-343706632
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that `/nix/store` on disk images is compressed in SquashFS. How come disk image compression gets size down by two thirds? Impressive, anyway.

You probably think about installation media images (.iso). Virtual machine images (.qcow2, .ami) are meant to be mutable, this is why they contain uncompressed /nix/store.

(In fact virtualization software often keeps the original image unmodified by storing writes performed by the guest operating system in a separate file, while all that a guest sees is a single writable disk. In this case it is perfect to keep the read only disk in the form that is compressed and supports fast random read access, and qcow2 compression provides exactly this.)
