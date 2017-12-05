From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.2 -> 2.3.3
Date: Tue, 05 Dec 2017 23:30:26 +0000
Message-ID: <32323.c349476675@nixpkgs.nixlore.dev>
In-Reply-To: <32323@nixpkgs.nixlore.dev>
References: <32323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32323#issuecomment-349476675
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caugner I think that would have to be done in the gnome3 module (`services.gnome3`) or a nextcloud-client module since the files under `pkgs` aren't supposed to know about NixOS config (they're meant to be able to be used on non-NixOS systems).

I couldn't find a good example, but here's something: https://github.com/NixOS/nixpkgs/blob/4b3df44fabeb60da777d27dba15e5c4f1154e65d/nixos/modules/services/web-servers/uwsgi.nix#L8-L10

You could override it like that and add it to `environment.systemPackages`.

An alternative approach would be to make a gnome-ified overlay, that when enabled automatically overrides packages like this without necessarily installing them.  To my knowledge there isn't anything like this yet.
