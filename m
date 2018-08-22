From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] update NixOS fdisk instructions based on my flow (18.03)
Date: Wed, 22 Aug 2018 22:15:31 +0000
Message-ID: <45478.c415199431@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478#issuecomment-415199431
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for asking.

It's not that I wanted to preserve partitions -- I was wiping/repartitioning my SSD as part of this install.
I can't tell what was the reason the original instructions gave me issues -- they somehow did, then I documented my steps for myself / others with similar issues (?).
I can't tell which of these only occurred for me and which could be more general. If not useful, feel free to close.

Changes included:
- partition table type MBR -> GPT: helped me solve an error `File system "/boot" is not on a GPT partition table`. edit: also error `warning: this GPT partition label contains no BIOS Boot Partition; embedding won't be possible`
- `fdisk` -> `gdisk` -- iirc this was needed for the partition table difference above.
- add button presses for some missing prompts, though potentially tweaked toward `gdisk`.
- boot partition size: helped me solve error #34508.
- vfat signature warnings: ignore if applicable.
