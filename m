From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Wed, 24 Oct 2018 19:35:46 +0000
Message-ID: <49074.c432799041@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-432799041
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to explain the removal of the wxGUI switch in `veracrypt` : in fact it was never working (build failing if set to false).

To build VeraCrypt text-only you still need wxGTK **and** you need to rebuild wxGTK without GUI too...
See https://sourceforge.net/p/veracrypt/tickets/30/
So this is totally unpractical and it won't reduce the closure size...

Moreover, the normal build provides **both** GUI and text-only interfaces so it is perfectly usable in pure CLI contexts already. The NOGUI build doesn't make much sense in the end.
