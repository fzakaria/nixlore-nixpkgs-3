From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME module does not request certificate afte rebuild
Date: Wed, 26 Feb 2020 04:09:58 +0000
Message-ID: <81069.c591228744@nixpkgs.nixlore.dev>
In-Reply-To: <81069@nixpkgs.nixlore.dev>
References: <81069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81069#issuecomment-591228744
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you want each certificate to renew each and every time you rebuilt your system? That sounds like much more of a problem.

You could always manually execute the certificate service any time you want, but the intention is that you utilize systemd and make services depend on other services. Why provision a certificate unless you need it. If you need it, declare it so and it will be provisioned.
