From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 04 Feb 2015 16:39:12 +0000
Message-ID: <4678.c72888663@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72888663
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yes, I'm aware. It's a bit confusing, but I think for the moment it's the most effective way to test this PR without distractions. It's probably a good idea to revert the memtest+ -> memtest change once we have assured actually booting memtest works.

I've just tested memtest86+ 5.01 with the iso_minimal from master on qemu and it seems that one has the same problems. So syslinux(or its configuration) isn't the cause of the failing memtest problem.

Anyway, since this isn't the place to discuss memtest86+ issues, I've submitted issue #6145.
