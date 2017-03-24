From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] travis: sudo: true, to gain 4G of RAM, as per @domenkozar suggestion to fix #24200
Date: Fri, 24 Mar 2017 16:39:43 +0000
Message-ID: <24258.c289075513@nixpkgs.nixlore.dev>
In-Reply-To: <24258@nixpkgs.nixlore.dev>
References: <24258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24258#issuecomment-289075513
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> `GC_INITIAL_HEAP_SIZE=128k nix-env -qa`

May help with `-qa`, but `eval-release.nix` wants >4GiB virtual address
space even with this option set.

>> `echo 1 > /proc/sys/vm/overcommit_memory`

Which requires root anyway, right?
