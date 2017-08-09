From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 09 Aug 2017 07:31:16 +0000
Message-ID: <28029.c321176884@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-321176884
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith This continues to provide hardening support for both nix-build nix-shell. Outside of either of those two, NIX_HARDENING_ENABLE env var won't be set, and thus system-wide gcc will no longer default to enabling hardening.

Regarding optimization and debug builds: I only see three options:

1. Allow hardening to silently fail because the user and/or build system passed -O
2. Silently override the user/build-system supplied -O with -O2 when hardening is enabled
3. When the user supplied flag conflicts with the hardening flag, have the wrapper print an informative error and exit non-zero

At the present moment, this implements number 1, though as noted earlier I'm interested in moving to either of the latter two options.
