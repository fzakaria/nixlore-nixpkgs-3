From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sun, 29 Nov 2015 13:05:28 +0000
Message-ID: <11079.c160415704@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-160415704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in case of x11/xorg the protocol (lib to server) is versioned so that different libs can communicate with a different server version, however in reality this is not always given.

We were always letting packages use those X libraries that they were built against. So far `libGL` and related libs are the only significant cases where we do such re-linking during runtime (to allow proprietary drivers). I haven't noticed anyone having problems with X due to this, but we have significantly smaller user base than Ubuntu. (I only occasionally run packages linked many months ago while keeping the often-used packages fairly up to date.)

> That is not an option. jack-clients can auto-start the server. The mechanism is provided by libjack.

I'm perhaps too active in things I don't understand (jack) ;-) I assumed it's a daemon that's run globally by init (perhaps socket-actived or such). It will likely need more thought then...
