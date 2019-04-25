From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete systemConfig kernel parameter?
Date: Thu, 25 Apr 2019 22:00:44 +0000
Message-ID: <60184.c486853457@nixpkgs.nixlore.dev>
In-Reply-To: <60184@nixpkgs.nixlore.dev>
References: <60184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60184#issuecomment-486853457
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some archaeology. It was originally introduced in this commit https://github.com/NixOS/nixpkgs/commit/c10fe148a3d043dcb288117ad6385e7ec4e62957#diff-c27013ebbf59ccaa7c0c4b9ab9ca98f8

and was deleted in this commit https://github.com/NixOS/nixpkgs/commit/c4f910f55015b150bebe3d3ecdea76c1aa8bbcca#diff-54f05a2ce016b2d32c895218864e484c

It indeed seems to be unused
But note the commit message:

> However, the GRUB menu
>  builder still needs to add `systemConfig' to the kernel command line
>  for compatibility with old configurations.

This was so that older generations on your system would still boot.   Given that I think most of 
us do not have to boot back to configurations from years ago, I think we can safely remove it now.
