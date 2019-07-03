From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Wed, 03 Jul 2019 21:30:18 +0000
Message-ID: <29661.c508261839@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-508261839
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh @stephane-rolland I think I figured it out and it's a one-word fix :). Just change `-isystem` to `-idirafter`. The former was screwing up the import search path by putting the `glibc` include path ahead of the standard system search paths; see [here](https://gcc.gnu.org/onlinedocs/gcc/Directory-Options.html).

See my [latest branch](https://github.com/codedownio/nixpkgs/blob/add-cling/pkgs/applications/science/misc/root/cling.nix) for the current version. I'll open a PR for this once I confirm everything looks good.
