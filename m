From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sd-image: FAT free /boot
Date: Wed, 03 Jul 2019 03:04:36 +0000
Message-ID: <62462.c507919300@nixpkgs.nixlore.dev>
In-Reply-To: <62462@nixpkgs.nixlore.dev>
References: <62462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62462#issuecomment-507919300
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 it should be possible, though in the interest of ease of use, not worthwhile, we end up putting that partition as "a" default firmware, which is for the most popular aarch64 platform.

We would still need to reserve the same amount of space in front of the system. So there would be no gain, other than removing a partition that isn't used by the system anymore.
