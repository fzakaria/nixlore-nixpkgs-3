From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iana-etc: 2.30 -> 20170317
Date: Fri, 24 Mar 2017 16:20:56 +0000
Message-ID: <24053.c289070420@nixpkgs.nixlore.dev>
In-Reply-To: <24053@nixpkgs.nixlore.dev>
References: <24053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-289070420
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for getting one of these two PR's merged!

Turns out, after lots of debugging, our outdated /etc/protocols is behind the problems I'm experiencing with mono as part of #24093 (!!).  I wouldn't be surprised if other things were similarly broken in confounding ways-- it turns out that with our current /etc/protocols, looking up "ip" protocol yields '4' (ipip/ipencaps) instead of '0'.  If it's not problematic this might be worth getting into 17.03 O:).
