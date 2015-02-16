From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update: usb-modeswitch 2.2.0 -> 2.2.1
Date: Mon, 16 Feb 2015 16:04:27 +0000
Message-ID: <6310.c74530808@nixpkgs.nixlore.dev>
In-Reply-To: <6310@nixpkgs.nixlore.dev>
References: <6310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6310#issuecomment-74530808
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, no. My understanding of `name` is that it's a relic from the time when attribute names weren't descriptive enough to map to common package names. The main problem was that dashes weren't allowed.

That's no longer the case, and actual use of `name` by users is slow and discouraged. I've heard talk - no idea where or by whom - of getting rid of `name` entirely, presumably in favour of an unambiguous `version` attribute. I think that's the right way to go.

Meanwhile, this method, my preferred `let version = "2"; in`, or just `name = "foo-2"` are all accepted.
