From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Wed, 21 Feb 2018 14:24:14 +0000
Message-ID: <35223.c367341995@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-367341995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is related to Socket: http://cpansearch.perl.org/src/PEVANS/Socket-2.027/t/getaddrinfo.t
a dependency of this module. Looks like it only fails in nix build sandbox. Also I am surprised why it needs DNS to resolve `127.0.0.1`. The lazy patch would be to just remove `t/getaddrinfo.t` and call it a day.
I don't think we need to test getaddrinfo on Nixos. This is pretty basic stuff.
