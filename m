From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 16 Dec 2026 21:21:57 +0000
Message-ID: <548689.r6374533851@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#pullrequestreview-6374533851
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212157.WX8FpuCAP4Uy5GdQdzJiAp5VH1x1t2Sy1hCtEYttxRk@z>

Changes requested.

I think it's never the user's intention to expose `null` to the generated INI, so we should either:
a. use `null` only as a intermediate value, like `appConfig.<name>.{allowed,system}` (along with the assertion https://github.com/NixOS/nixpkgs/pull/548689#discussion_r4952756549)
b. filter final `null` values so that the key is skipped from the generated file (so it would fall back to upstream's built-in default)
c. remove the `nullOr` wrapping from the option

One way to improve (b) in the future could be installing the upstream default config to `/etc/geoclue/geoclue.conf` and writing the module-generated config as an "overwriting parameters file"[^1] under `/etc/geoclue/conf.d`. That would make the missing keys fall back to the upstream default config, rather than the built-in values.

[^1]: https://man.archlinux.org/man/geoclue.5#SYNOPSIS
