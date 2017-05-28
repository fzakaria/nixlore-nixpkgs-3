From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dkimproxy: init at 1.4.1
Date: Sun, 28 May 2017 18:06:55 +0000
Message-ID: <26147.c304530496@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147#issuecomment-304530496
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here it is, I guess my overriding the `configurePhase` removed the `preConfigure` from `pkgs/development/perl-modules/generic/builder.sh`; so here it is made "by hand".

Now `dkim_responder.pl` no longer fails when run under `env -i`.
