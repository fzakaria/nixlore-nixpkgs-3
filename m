From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv for nix-shell is broken on master
Date: Thu, 20 Jul 2017 20:19:20 +0000
Message-ID: <27493.c316818276@nixpkgs.nixlore.dev>
In-Reply-To: <27493@nixpkgs.nixlore.dev>
References: <27493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27493#issuecomment-316818276
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra What I proposed to @copumpkin in `##nix-darwin` was:

1. Immediately add notice to `setup.sh` aborting with nice message ("Upgrade Nix or upgrade Bash", etc) if Bash is too old. Then people won't get blindsided by `nixpkgs-unstable`.

2. Release `1.11.13` with @domenkozar's change---and also a fix for https://github.com/NixOS/nixpkgs/pull/27427 I'll write. (Not opposed to making it use nixpkgs's `build-env`, but I can crank out the whitespace flexibility I proposed quicker as a stop gap).

I don't think either of those will take much longer, if at all, than a revert. I do wish all this never happened---but if the latency is indeed comparable, I rather do that which I deem the better solution. Also, FWIW while what's currently there can bet written without namerefs, https://github.com/NixOS/nixpkgs/pull/26805 will require them or copious eval. Besides that being sketchy, it's harder for me to debug too.
