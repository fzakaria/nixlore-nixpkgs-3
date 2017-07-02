From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "i3: add `configFile` to enable cutom configuration locations"
Date: Sun, 02 Jul 2017 15:25:25 +0000
Message-ID: <27046.c312498343@nixpkgs.nixlore.dev>
In-Reply-To: <27046@nixpkgs.nixlore.dev>
References: <27046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27046#issuecomment-312498343
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you that we don't need two ways of setting the configuration file for `i3`.

However I'd rather drop the `services.xserver.windowManager.i3.configFile` option because of the following reasons:

- people using `Nix` without `NixOS` have the possibility to amend the configuration file using `config.nix`
- the change is analogous to the structure of packages like `termite` (optional `configFile` argument, `symlinkJoin` expression), so this would be more consistent

just my 2 cents...
