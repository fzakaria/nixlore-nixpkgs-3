From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: traefik: ship webui
Date: Mon, 01 Jun 2020 21:18:15 +0000
Message-ID: <41378.c637107226@nixpkgs.nixlore.dev>
In-Reply-To: <41378@nixpkgs.nixlore.dev>
References: <41378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41378#issuecomment-637107226
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building javascript frontends with Nix unfortunately isn't quite nice, and the tooling we have isn't too good either.  I doubt we'll be able to solve this any time soon.

@ljani, in the meantime traefik has been bumped to 2.x (in https://github.com/NixOS/nixpkgs/pull/76723) - would you be up to create a PR adding a `traefik-bin` derivation, that ships the webui?

Users that want it could then set `services.traefik.package = pkgs.traefik-bin;` to get the webui, which sounds like a good compromise.
