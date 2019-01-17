From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-osmosdr: 0.1.4 -> 4d83c60, Added support for Soapysdr
Date: Thu, 17 Jan 2019 11:52:01 +0000
Message-ID: <53646.c455145388@nixpkgs.nixlore.dev>
In-Reply-To: <53646@nixpkgs.nixlore.dev>
References: <53646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53646#issuecomment-455145388
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked to someone called `Hoernchen` in irc://freenode#osmocom who is a longtime contributor to gr-osmosdr. he agreed that a release should be created (after i mentioned the debian-90+patch situation).
the gr-osmosdr maintainer called `horizon`(on irc) is thought to be quite active in irc, but went offline a couple of days ago and might be on vacation. i will keep an eye on him coming back online and keep pushing for a proper release.

For the time being I would be in favour of using a pinned commit in `master`.

@greydot @markuskowa regarding the libbladeRF support. i have no way of testing that it works as i dont own a bladerf.
currently `soapybladedrf` is included in `soapysdr-with-plugins` which is being used here. so bladerf might already work going the `libbladerf`->`soapybladerf`->`soapysdr`->`gr-osmosdr` route.

If that is not sufficient for you (or you prefer `libbladerf`->`gr-osmosdr`) i could add the dependency and test up to the point of having it compile. but as stated: i cannot test with a bladerf.
