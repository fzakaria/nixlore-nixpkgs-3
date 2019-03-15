From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales broken on FHSUserEnv
Date: Fri, 15 Mar 2019 22:32:20 +0000
Message-ID: <56347.c473461579@nixpkgs.nixlore.dev>
In-Reply-To: <56347@nixpkgs.nixlore.dev>
References: <56347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56347#issuecomment-473461579
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the order of `glibc_multi` and `glibcLocales` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-userenv/env.nix#L40 make the `en_US.UTF-8` variant work again.

However the the `C.UTF-8` does not longer work as it seems the `glibcLocales` derivation doesn't include the `C.UTF-8` locale.

Might be an oversight of in https://github.com/NixOS/nixpkgs/pull/54485.

@Mic92 shouldn't `glibc-locales` include `C.UTF-8` too?
