From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building GHC with nix-shell errors on macOS 10.12
Date: Mon, 04 Sep 2017 21:30:27 +0000
Message-ID: <28997.c327030340@nixpkgs.nixlore.dev>
In-Reply-To: <28997@nixpkgs.nixlore.dev>
References: <28997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28997#issuecomment-327030340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a tool suitable for various purposes &ndash; with `-A` or with `-p` or with custom `shell.nix`, for example.

Most of the differences from the real build are just conscious choices, as you don't want to be in an isolated temporary directory, you don't want to unpack the source or other phases ran automatically, you may want your `$PATH` or not (`--pure`), etc.   Occasionally I think I saw an unintentional difference, i.e. probably a bug.
