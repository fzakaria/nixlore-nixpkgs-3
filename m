From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 00:44:14 +0000
Message-ID: <43133.c429677946@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429677946
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I have no idea how Signond comes into play here rofl

As I understand it, Signond is Qt-based implementation of the daemon. The new team thought that Qt sucks or something and decided to rewrite it to use GLib, creating GSignOn(d).

Both projects offer a D-Bus API but they are not 100% compatible, so they need different glib binding libraries.

We probably need to package only one of those, and I would choose the GLib variant, since it is the one maintained today.
