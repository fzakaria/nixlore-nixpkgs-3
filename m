From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ACME test cleanups
Date: Sat, 02 May 2020 11:33:19 +0000
Message-ID: <85503.c622939509@nixpkgs.nixlore.dev>
In-Reply-To: <85503@nixpkgs.nixlore.dev>
References: <85503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85503#issuecomment-622939509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy  This did a great work on making the acme server infrastructure reusable for other vm tests that also involve acme certificates! :heart: 

Do you have any plans on moving more of the tooling into `common/acme/*`?

I could imagine the `acme` and `dnsserver` machine configurations being moved there entirely, and `networking.nameservers = lib.mkForce [ nodes.dnsserver.config.networking.primaryIPAddress ];` also being part of `./common/acme/client`.

Once the acme tooling is easy usable elsewhere, we could then stop setting `enableACME` to false in some other VM tests.
