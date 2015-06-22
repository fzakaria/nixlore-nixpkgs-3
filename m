From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Mon, 22 Jun 2015 17:02:05 +0000
Message-ID: <8324.c114179370@nixpkgs.nixlore.dev>
In-Reply-To: <8324@nixpkgs.nixlore.dev>
References: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324#issuecomment-114179370
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, people reported success with proot to avoid rebuilds when having low permissions. https://nixos.org/wiki/How_to_install_nix_in_home_(on_another_distribution)

IMHO read permissions aren't needed to find whether a file is symlink, and my quick tests confirm that (including `readlink -f`), but maybe they do something else as well.
