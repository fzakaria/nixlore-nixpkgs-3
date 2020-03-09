From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Mon, 09 Mar 2020 17:35:21 +0000
Message-ID: <80447.c596673239@nixpkgs.nixlore.dev>
In-Reply-To: <80447@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#issuecomment-596673239
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me try to summarize the issue here and propose some solutions:

`matrix-synapse` 1.10 requires `LC_CTYPE` and `LC_COLLATE` to be set to `C` when using a postgresql database for persistence (which basically means that postgresql should ignore any locale-preferences: https://www.postgresql.org/docs/12/locale.html). This only affects new databases, existing databases will remain usable, but `matrix-synapse` will start with a warning.

I'm also pretty sure that the majority of setups isn't affected by this since the database was configured properly in 19.09 and older. Since b2d67c08d03679ba1b9a928ac5610ad940846e7f the `matrix-synapse` module uses the `ensure*` options that don't configure the database properly (this change is only on `nixos-unstable`).

My original solution added the `lc_{ctype,collate}` options to the `ensureDatabases` option in the `postgresql`-module. As @grahamc noted this has the downside that we break declarativity here: the options won't be taken into account if the database already exists, so if we want to "ensure" a database to exist, but it already exists, the database won't be configured properly. I'd also like to mention that I'm pretty much against automated migration since Nix isn't designed to handle application's state at the moment and there's a lot of stuff that can go wrong (e.g. when using `nixops deploy --allow-reboot`).

I can currently think of the following solutions:

* drop database management entirely and do the setup in the test. This will only affect new setups as existing setups already have an existing database. This is already done for `nextcloud`, `codimd`, `slurm` and a few more (my preferred solution atm).

* Use `initialScript` in the module (this is probably a bad idea since the database won't be configured if `matrix-synapse` is deployed to a machine with an already existing postgresql since `initialScript` will only be used at the *very* first startup of postgresql).

* Leave it as it is. This has the downside that new matrix-synapse setups will probably have trouble upgrading since the database-creation will be done again since `/var/lib/matrix-synapse/db-created` doesn't exist.

I think the best solution is to remove the database configuration entirely for now.

@mguentner @fpletz @fadenb @aanderse @grahamc @kampka  thoughts on this?
