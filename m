From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 13:12:39 +0000
Message-ID: <83667.c605633640@nixpkgs.nixlore.dev>
In-Reply-To: <83667@nixpkgs.nixlore.dev>
References: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667#issuecomment-605633640
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an Idea:

Instead of modifying `nix-support`, `pkgsStatic` can clone the same mechanism into a separate store path. I.e., the adapter adds an implicit output "nix-static-inputs" that contains the paths that are currently added into `propagated-build-inputs`. The adapter can then make use of that file to insert those dependencies back into the build environment.

I don't know if that would be viable for Python too.

What do you think?
