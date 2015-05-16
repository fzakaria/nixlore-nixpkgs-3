From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Add isPc helper to replace (isi686 || isx86_64)
Date: Sat, 16 May 2015 08:40:38 +0000
Message-ID: <7846.c102589837@nixpkgs.nixlore.dev>
In-Reply-To: <7846@nixpkgs.nixlore.dev>
References: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846#issuecomment-102589837
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the name i686 [implies](https://en.wikipedia.org/w/index.php?title=I686) that the HW shouldn't be too old and e.g. support MMX and some other features.

For a long time I meant to ask why we have various functions for platform categorization in [lib/systems.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/systems.nix) and then in stdenv we just [redefine the same groups](https://github.com/NixOS/nixpkgs/blob/master/lib/systems.nix#L189) without using the previous implementation. Perhaps I misunderstand the purpose of `systems.nix`.
