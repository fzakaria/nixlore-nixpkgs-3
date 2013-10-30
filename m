From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit and other should raise and error if no sha256 or similar was specified
Date: Wed, 30 Oct 2013 13:34:47 +0000
Message-ID: <1140.c27388951@nixpkgs.nixlore.dev>
In-Reply-To: <1140@nixpkgs.nixlore.dev>
References: <1140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1140#issuecomment-27388951
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should definitely be checked. Without a sha256, it's not even a fixed-output derivation, so it may be executed in a chroot where it will always fail.

Maybe Nix should barf if an outputHash attribute is present but is empty.
