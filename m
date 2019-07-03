From: "wiktor-k" <wiktor-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Wed, 03 Jul 2019 19:21:00 +0000
Message-ID: <63964.c508223905@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-508223905
X-GitHub-Login: wiktor-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog, `self-sigs-only` as far as I understand will drop all non-self-signatures from a key. So compared to keys.openpgp.org you can import any key and you'll get full User IDs, no verification necessary so as many keys as SKS has you can import them all and they'll be usable (currently keys with no User IDs aren't nicely supported in GnuPG).

The real drawback of `self-sigs-only` is no Web of Trust. This is an issue for some parties (e.g. Gentoo that [has their own CA](https://lists.gnupg.org/pipermail/gnupg-users/2019-July/062202.html)).

I'm not pushing for it, just wanted to share the option.

(For some closed circles and when one controls the domain [Web Key Directory](https://www.kernel.org/category/signatures.html#using-the-web-key-directory) is a fine middle-ground, keys are fetched over secure connection and cannot be spammed. Gentoo and Debian already publish developer key's via WKD, is NixOS planning to? :) ).
