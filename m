From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Sun, 14 Jun 2015 20:01:51 +0000
Message-ID: <8324.c111870756@nixpkgs.nixlore.dev>
In-Reply-To: <8324@nixpkgs.nixlore.dev>
References: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324#issuecomment-111870756
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the code I read, the canonicalization in findutils is done by traversing up the file path and seeing if each level is actually a symlink.

Also, chroot isn't an option if you don't have privileges, which is one of the main reasons one may want to run nix in a homedir.
