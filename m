From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPAddressDeny=any present when firewall is disabled
Date: Mon, 04 Jun 2018 06:06:40 +0000
Message-ID: <41250.c394243857@nixpkgs.nixlore.dev>
In-Reply-To: <41250@nixpkgs.nixlore.dev>
References: <41250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41250#issuecomment-394243857
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unrelated to the normal firewall but a part of systemd's built-in access controls: http://0pointer.net/blog/ip-accounting-and-access-lists-with-systemd.html

You should have this error with ```networking.firewall.enable = true;``` as well.

My guess is that you are running kernel 4.9 which the relevant kernel support was only introduced in 4.11.
