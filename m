From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Tue, 18 Nov 2014 11:35:58 +0000
Message-ID: <4998.c63457385@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-63457385
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The reasoning is in #1424. There is a circular dependency between bash and glibc for the `system()` call. Normally this is snipped by `/bin/sh` but on other platforms this is impure.
So the glibc+bash package is one solution, another option would be to move the global state elsewhere, like `/nix/store/global/bin/sh` or `/nix/var/nix/bin/sh`...
