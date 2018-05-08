From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Tue, 08 May 2018 01:22:17 +0000
Message-ID: <40039.c387255093@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387255093
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I added `libgpgerror` to the `buildInputs` and removed the `STACK_IN_NIX_EXTRA_ARGS` line. This worked. Thank you. However, if I use `stdenv.mkDerivation` in place of `haskell.lib.buildStackProject` or if I work outside of a `nix-shell`, installing `gpgme` and `libgpg-error` with `nix-env -i`, my haskell project does not compile and results in the same error that I initially posted. Is this to be expected? If so, can you please explain why?
