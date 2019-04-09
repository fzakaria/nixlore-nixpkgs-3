From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Tue, 09 Apr 2019 21:58:09 +0000
Message-ID: <58611.c481455503@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-481455503
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be warranted but I still have similar concerns as @copumpkin on https://github.com/NixOS/nixpkgs/commit/d6454e6a1593f12e17d982a1ad30c97ca7cf130a. This functionality won't work on nixos either (`/etc/ssl` is readonly) and introducing frameworks could have some undesirable side effects or issues like https://github.com/NixOS/nix/issues/2523.

I marked it wip because I only tested the bootstrap build, not the full stdenv yet.
