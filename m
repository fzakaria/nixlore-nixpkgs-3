From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Mon, 11 Jun 2018 19:07:51 +0000
Message-ID: <41843.c396352423@nixpkgs.nixlore.dev>
In-Reply-To: <41843@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#issuecomment-396352423
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`click` [only checks "for a good unicode environment" on python3](https://github.com/pallets/click/blob/master/click/core.py#L693), and [if `codecs.lookup(locale.getpreferredencoding()).name` raises an Exception](https://github.com/pallets/click/blob/master/click/_unicodefun.py#L56).

We now replace the `locale` binary [that's being called by click](https://github.com/pallets/click/blob/master/click/_unicodefun.py#L66). This doesn't change behaviour of `codecs.lookup(locale.getpreferredencoding()).name`, though - which seems to require `LC_ALL/LANG` to be set.
