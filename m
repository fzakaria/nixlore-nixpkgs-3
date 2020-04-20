From: "int-index" <int-index@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.6.1 -> 3.6.3
Date: Mon, 20 Apr 2020 23:24:22 +0000
Message-ID: <82377.c616862139@nixpkgs.nixlore.dev>
In-Reply-To: <82377@nixpkgs.nixlore.dev>
References: <82377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82377#issuecomment-616862139
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `arc-theme` with this patch ate my RAM (16GiB), froze the system, and I had to hard reset. This broke my file system and I had to rescue it by booting up a USB stick and doing `fsck`.

Then I added 16GiB of swap and tried again. It ate my swap. I had to revert this patch locally and use `libsass-3.6.1`.

Maybe we should mark `arc-theme` as broken for now?
