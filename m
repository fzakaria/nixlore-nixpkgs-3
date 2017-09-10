From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-trollius status
Date: Sun, 10 Sep 2017 15:07:16 +0000
Message-ID: <29208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29208
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I researched the status of the python-trollius package during the NixOS sprint in Amsterdam today; I didn't manage to finish it so I'm just leaving my notes here, in the hope that they might be useful to future visitors. Perhaps someone can finish my work.

The python-trollius on master package fails to build for python 3.6; this is not entirely surprising, because the current and last version of trollius (2.1) supports Python 2.7, 3.3 and 3.4; even though I can't find which versions were supported for the package currently in NixOS (trollius 1.0.4) it is unlikely that 3.6 was ever in the list of supported Python versions.

A first step could be to upgrade Trollius to 2.1, and make sure that the `disabled` flag is true for any Python versions other than 2.7, 3.3 and 3.4

By the way, the current version (at 02dd90a3c598) of trollius in NixOS is explicitly disabled for python 3.4; I'm not sure if that was an error at the time (it might have been a sloppy way of saying `isPy3k`), or whether the list of supported Python versions for trollius actually explicitly excluded Python 3.4 for the 1.0.4 version.

Of more general concern is that Trollius itself is deprecated:
http://trollius.readthedocs.io/deprecated.html#deprecated

This raises the question whether we can get rid of Trollius altogether at some point in the near future. At present there are still some packages that require it. I have researched some, but not all, of those:

* oslo-messaging: the present version in nixpkgs (2.7.0) requires trollius, but more recent versions don't (anything above 4.4.0 seems to be OK)

* ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29208
