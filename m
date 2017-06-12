From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Mon, 12 Jun 2017 13:10:25 +0000
Message-ID: <26492.c307784455@nixpkgs.nixlore.dev>
In-Reply-To: <26492@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#issuecomment-307784455
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Thanks! Will test on my machines in the next couple of days.

Problems I see without testing:

* You introduce tabs in xen-dom0.nix (and I can now assume your tabstop = 8 :) )
* The systemd patch is ugly. It potentially slows down complete system
  boot by 10s. Is it upstream somewhere? Can we get it from upstream?
  If not, how do they solve the same problem upstream?
* Can 4.8's oxenstored build without systemd dependency? (A problem for
  SLNOS which uses s6 init).
