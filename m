From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 20 Jun 2019 20:16:34 +0000
Message-ID: <63494.c504167162@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-504167162
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think whether you prefer to use `substituteInPlace` on the config file or write a bespoke config using `pkgs.writeText` and then wrap the executable with `makeWrapper` is up to you, honestly. If the configuration isn't especially complicated I'd probably use `pkgs.writeText` as it's a little less fragile, but you'd have to play with it.

One question is, can why3 load/merge multiple config files? I.e. if I point it to load `provers.conf` (containing a bunch of hardcoded absolute store paths), can I also load `$HOME/.config/why3.conf` (or whatever) too, and have the values merged? That would be the ideal case: we could just write out part of a config file that specifies the solver paths, and let other config options default/use what the user specifies.
