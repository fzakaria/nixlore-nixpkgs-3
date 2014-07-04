From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: upgrade to 2.71, fixed dnsmasq module
Date: Fri, 04 Jul 2014 09:23:10 +0000
Message-ID: <3167.c48024296@nixpkgs.nixlore.dev>
In-Reply-To: <3167@nixpkgs.nixlore.dev>
References: <3167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3167#issuecomment-48024296
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can make dbus optional if anybody needs it. But given the state of dnsmasq package now, I'd guess almost nobody uses it :) So it's probably too much to make hydra build two packages of dnsmasq (so almost everybody will install the one package built by hydra anyway).

Also it doesn't depend on systemd it depends on "dbus_libs". But I'm not sure how big and how often it's used on freebsd or macosx. (And yes I believe nobody uses dnsmasq from nixpkgs on non-nixos linux distribution).

All in all, does anybody need dnsmasq without dbus?
