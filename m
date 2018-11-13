From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Tue, 13 Nov 2018 16:30:47 +0000
Message-ID: <34902.c438337876@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-438337876
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wouldn't be too hard or controversial to add an `--auto-rollback` option to nixos-rebuild if any of the systemd units are failing to start, and then add that as an option to the autoUpgrade module.

Then if you want anything more complicated, add the to checks to the specific units postStart or create a new unit with your checks.

Note that the rollback might be failing as well so it isn't entirely fool-proof.
