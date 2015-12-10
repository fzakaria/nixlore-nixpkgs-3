From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basemap: enabled
Date: Thu, 10 Dec 2015 08:32:38 +0000
Message-ID: <11578.c163533053@nixpkgs.nixlore.dev>
In-Reply-To: <11578@nixpkgs.nixlore.dev>
References: <11578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11578#issuecomment-163533053
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and re-pushed.

The `disabled` part was mostly for pypy. This incompatibility arises because of `numpy`, so I suppose that only keeping the `disabled` attribute in the `numpy` derivation is enough.

I only added the `isPy3k` (which could have been simplified as `disabled = isPyPy`) because this is what I was able to test. I have no idea if making numpy compatible with pypy will be enough for basemap to work with it.
