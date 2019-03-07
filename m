From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 07 Mar 2019 20:10:48 +0000
Message-ID: <56227.c470675722@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-470675722
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `key` has to be set as well, I can't find code which sets `key` to `_file`.

I see, I'll play with it later.

> looks like `config.platform` deserves an option

Yep, I need to play with that too.

> config = builtins.intersectAttrs options config1;

Good catch.

> what do you think about idea to NOT evalModules if `config == {}`?

That would require keeping `config.whatever or false` things across nixpkgs and you wouldn't be able to use derived `config.use` options.

> `allowUnsupportedSystem`, `allowBroken`, `permittedInsecurePackages`, `allowInsecurePredicate`, `allowUnfreePredicate`, `whitelistedLicenses`, `blacklistedLicenses`, `packageOverrides`

> nixpkgs.config.use.headless containers example

I see, I guess if you like it I can push other changes built on top of this to this branch too, I was holding onto them because I wanted to keep this small.

Also, I'm still debating the order of patches, now I'm thinking maybe the `evalModules` patches and related should go first after all so that they can be split into a separate PR and merged even if `extraScope` and `use` are :-1:ed.

I think `evalModules` is the most important thing here as `nixpkgs.config` is currently a mess.
