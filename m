From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Sun, 23 Aug 2015 10:14:48 +0000
Message-ID: <8299.c133813054@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-133813054
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for the hard work! While looking though it, I've stumbled across one more potentially bad problem -- some Runtime libraries are patched (e.g. [alsa-lib](http://lpaste.net/139504)) to find their own needed libraries, so in long-term using linker to do our job can be wrong. We may need to build our own Runtime and then point Steam at it with STEAM_RUNTIME variable; I'll look at this approach later today.
