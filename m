From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sun, 29 Nov 2026 11:02:30 +0000
Message-ID: <594651.rc4731111470@nixpkgs.nixlore.dev>
In-Reply-To: <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev> <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651#discussion_r4731111470
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129110230.0C0bj-TDOqZCacOu2Gc9lRUCvFmBkZFIbvl9EFtuGgg@z>

> diff --git a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
> @@ -76,10 +77,12 @@ impl Renderer<'_> {
> [...]
> -            config.extra_entries
> -        );
> +        let (before, after) = match config.extra_entries_position {
> +            ExtraEntriesPosition::End => ("", config.extra_entries.as_str()),
> +            ExtraEntriesPosition::BeforeGenerations => (config.extra_entries.as_str(), ""),
> +        };
> +        let conf =
> +            format!("{header}{before}{generations}\n# {distro} boot entries end here\n\n{after}");

Same issue as in `limine-install.py`: if `config.extra_entries` is non-empty and doesn't end with `\n`, `{before}{generations}` will concatenate `/{expand}{distro} generations` directly onto the last line of `extra_entries`.

Ensuring a `\n` separator when `before` is non-empty and doesn't end with `\n` would prevent that.
