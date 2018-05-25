From: "jakubfijalkowski" <jakubfijalkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.hlibsass` is unusable
Date: Fri, 25 May 2018 07:17:46 +0000
Message-ID: <38253.c391964471@nixpkgs.nixlore.dev>
In-Reply-To: <38253@nixpkgs.nixlore.dev>
References: <38253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38253#issuecomment-391964471
X-GitHub-Login: jakubfijalkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is with version combination. Unfortuanately, hLibsass version must strictly follow libsass version. Version 0.1.6.1 won't work with LibSass 3.5.x, you need to ugrade to hLibSass 0.1.7.0 or downgrade LibSass to 3.4.3 (as you have done).

I've answered the issue on my repo with a [more detailed story](https://github.com/jakubfijalkowski/hlibsass/issues/9#issuecomment-391963092). Also, in the [hLibsass README](https://github.com/jakubfijalkowski/hlibsass#hlibsass-and-libsass-version), there's a compatibility list.

I don't know Nix nor NixOs (unfortunately) but I will try to assist with the fix.
