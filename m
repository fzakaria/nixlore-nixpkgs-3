From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Tue, 02 Jun 2020 10:06:45 +0000
Message-ID: <66277.c637436333@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-637436333
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the options we can only pick between:

- raising the limit on hydra (we've already discussed this, it's hard to justify packages being 3GB)
- deleting all profiled builds
- stripping debug symbols

As an user I'd rather have debug symbols, so if there's a segfault I have something useful.

If I want to profile my builds, then I'll have to do some extra work.
