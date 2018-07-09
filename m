From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unexpected EOF reading a line (new incarnation of old bug)
Date: Mon, 09 Jul 2018 15:48:49 +0000
Message-ID: <43255.c403526188@nixpkgs.nixlore.dev>
In-Reply-To: <43255@nixpkgs.nixlore.dev>
References: <43255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43255#issuecomment-403526188
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than that, an output of `strace -f nix-build '<nixpkgs>' -A pkgsi686Linux.libdvdread_4_9_9` (which should work here, because you seem to be running Nix in single-user mode instead of via daemon) would be helpful as well if the error wasn't apparent enough from `set -x`.

Another thing that could be useful to reproduce this is the revision of nixpkgs you're running.
