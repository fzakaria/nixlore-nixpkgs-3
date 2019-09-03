From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd: support DNS-over-HTTPS
Date: Tue, 03 Sep 2019 10:17:05 +0000
Message-ID: <67829.c527397234@nixpkgs.nixlore.dev>
In-Reply-To: <67829@nixpkgs.nixlore.dev>
References: <67829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67829#issuecomment-527397234
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see much point in DoH after looking at it more closely. The point I dislike most is probably the whole protocol stack that is involved and doesn't make it any easier to implement / debug / run / ….  From a resolver perspective DoT provides (probably) all the benefits with less stuff in between. For consumers it is probably fine (if they are happy with HTTP2 & json).

I guess I am also influenced by the upstreams (so probably at least partially you) documentation discouraging it.

If things change around DoH we could still easily add the option. If someone needs it today they might just add that one socket unit themselves.

I think adding the `webmgmt` socket option to the module would probably be of more value.
