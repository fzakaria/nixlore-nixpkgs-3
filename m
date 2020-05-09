From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix build issue due to open-watcom-bin
Date: Sat, 09 May 2020 12:06:57 +0000
Message-ID: <87273.c626166060@nixpkgs.nixlore.dev>
In-Reply-To: <87273@nixpkgs.nixlore.dev>
References: <87273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87273#issuecomment-626166060
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz do you have any idea on why I was still able to build it before this PR, but it fails on some machines?

@flokli It depends on how the stat system call behaves. The EOVERFLOW case is triggered when certain fields in the legacy `struct stat` cannot represent values. For example, an inode number that doesn't fit in a 16-bit value triggers `EOVERFLOW` for the legacy stat system call: https://elixir.bootlin.com/linux/v5.4.39/source/fs/stat.c#L226 And 16-bit inode numbers seem ridiculously small these days...

There are other paths that trigger EOVERFLOW for stat, but the outcome is the same.
