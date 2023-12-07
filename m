From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Thu, 07 Dec 2023 11:19:52 +0000
Message-ID: <85336.c1845162277@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-1845162277
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The existing option `services.syncthing.extraOptions.gui.password` already covers what's being requested in the issue. One of the [secret management schemas](https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes) could be used to deal with the concern of plain text password. There's nothing to do here as far as I can tell.

There is nothing that can be done with the secret management schemas  because `services.syncthing.extraOptions.gui.password` is plaintext. This inevitably puts the plaintext password in world-readable nix store. I use [agenix](https://github.com/ryantm/agenix), so if the module would provide a `passwordFile` option, it would work nicely (I assume it would work as well with most of the other options mentioned in wiki then).
I had a `ExectStartPre` hack that would curl my agenix password file into the api, but it stopped working due to changes in the module or syncthing.
