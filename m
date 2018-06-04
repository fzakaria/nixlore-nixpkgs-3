From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are you supposed to use fetchpatch?
Date: Mon, 04 Jun 2018 12:54:36 +0000
Message-ID: <41401.c394344353@nixpkgs.nixlore.dev>
In-Reply-To: <41401@nixpkgs.nixlore.dev>
References: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401#issuecomment-394344353
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii To get a hash for `fetchpatch`, you can not use `nix-prefetch-url` because it does not postprocess the patch before computing the hash. You have to use the second method described by @Anton-Latukha: write a wrong hash, then copy the right hash from the error that is printed when you attempt to build the package.

We should document this in the manual near https://nixos.org/nixpkgs/manual/#sec-patches
