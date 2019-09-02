From: "ihnorton" <ihnorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 02 Sep 2019 18:47:19 +0000
Message-ID: <67187.c527222513@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-527222513
X-GitHub-Login: ihnorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the same steps as @tdenniston in [this comment](https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-526606504) on two different systems:
- similar Ubuntu 18.04 w/ AMD EPYC
- NixOS with `ami-0abf711b1b34da1af` (from this list: https://nixos.org/nixos/download.html) on a 16GB, 8 core, `AMD EPYC 7571` ec2 instance.

Both runs result in 100% pass for `tiledb_unit`. (however note that the install step fails because the install target created by cmake is called `install-tiledb` rather than `install`).
