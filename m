From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Wed, 23 Aug 2017 00:26:16 +0000
Message-ID: <28376.c324187170@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-324187170
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @globin @Mic92 I'd appreciate your feedback on a1c6bfe. I didn't squash it with the other commit because I'm not positive it's the right thing to do here.

It fixes an issue I noticed with nghttpx by providing a python interpreter for ocsp stapling. However this means pulling in python for `nghttp2` which I don't think is _bad_ but it does make it heavier which is leaving me with the feeling that I might not be thinking about a second order effect given how central `nghttp2` is in the build graph.

So I kept the commit separate in-case any of you have a really good reason for me to rethink how I'm solving this...
