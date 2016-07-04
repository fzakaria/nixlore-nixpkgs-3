From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: remove extraneous output from JSON
Date: Mon, 04 Jul 2016 18:17:59 +0000
Message-ID: <16701.c230336754@nixpkgs.nixlore.dev>
In-Reply-To: <16701@nixpkgs.nixlore.dev>
References: <16701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16701#issuecomment-230336754
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry guys!  I just added the `pushd` and `popd` thing yesterday in https://github.com/NixOS/nixpkgs/pull/16663.  I forgot that it prints stuff to stdout and I didn't notice it when I was testing the script (probably because this script prints so much junk to stderr that the new junk just blended in).  I just added it so we could use it as an alternative to `cd`, so I think its output should be directed to /dev/null.
