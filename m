From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Mon, 26 Nov 2018 13:11:27 +0000
Message-ID: <50316.c441633654@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-441633654
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra but reverting https://github.com/NixOS/nixpkgs/pull/42569  , according to its description, seems to do more harm than good.   

 sounds like a pretty nasty issue to me, and very related to the problems I was trying to solve with  this PR in the first place.

Also, as far as I know, `nscd` should actually already watch `/etc/resolv.conf` and invalidate when that file is touched.
