From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: add module
Date: Sat, 20 Jan 2018 09:05:11 +0000
Message-ID: <33151.c359157421@nixpkgs.nixlore.dev>
In-Reply-To: <33151@nixpkgs.nixlore.dev>
References: <33151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151#issuecomment-359157421
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module has now gotten a lot of improvements and bug fixes, also the client-configuration should work completely.

I have to admit that I didn't manage to get the stunnel client-mode to work with certificate validation, although I'm generating the correct configuration. The issue might have to do with SNI and I have to do some more experimenting to get it to work. I guess this is a problem with stunnel itself rather than NixOS, though it would be nice if someone could get it to work.

The systemd-service somehow manages to work correctly even with `Type = "forking";` set (as expected), I must've made some stupid mistake before. However, running it with a PID file still fails.
