From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby.dev
Date: Wed, 09 Mar 2016 20:52:05 +0000
Message-ID: <13601.c194502421@nixpkgs.nixlore.dev>
In-Reply-To: <13601@nixpkgs.nixlore.dev>
References: <13601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13601#issuecomment-194502421
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix parses the `2.3.0-dev` part as the version, which is considered newer than `2.3.0`.

Two ways around this:
1. Do something like `name = let parsed = builtins.parseDrvName ruby.name; in  "${parsed.name}-dev-${parsed.version}";`
2. Or alternatively (and _ideally_, IMO): `name = "${ruby.baseName}-dev-${ruby.version}";`

No. 2 would require adding a `baseName` passthru to the Ruby packages. I chose `baseName` as the attr name, because (I think) that's the name of the config entry that should correspond to the Ruby name (e.g. ruby/jruby/mruby/etc):

```
λ ruby -e 'puts RbConfig::CONFIG["RUBY_BASE_NAME"]'
ruby
```
