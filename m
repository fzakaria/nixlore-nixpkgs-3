From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mautrix: unify bridge modules
Date: Fri, 25 Dec 2026 14:56:41 +0000
Message-ID: <581772.r6508555298@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#pullrequestreview-6508555298
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225145641.6ioN4Kut40jnyP4r_-7ZZDO8ETGeo9LqCBaOy4lP8OQ@z>

Changes requested.

Thank you for doing this.

For the mautrix-telegram bridge part:
- The new Go `mautrix-telegram` package needs `NIXPKGS_ALLOW_INSECURE=1` due to
  the `olm` dependency.
  I think this could be avoided by building it with `goolm` by default like
  it's already the case for the `mautrix-{signal,gmessages,whatsapp}` packages,
  dropping the `withGoolm` option.
- As you've said in the release notes, migrating the database of the Python
  `mautrix-telegram` to the Go version requires `mautrix-telegram <= 26.09` and
  cannot be done with later versions.
  So I think we'll need to keep this intermediary version packaged in nixpkgs
  beside the latest one, just for database migrations.
- In the module, old Python `settings` attributes are being silently ignored.
  Some assertion could be raised here to signal that a manual migration is
  required.
  Likewise with the old `MAUTRIX_TELEGRAM_*` env variables no longer being
  read, either as assertions, or maybe in the release notes.
- `mautrix-telegram` v26.12 is now out.
- I no longer have time to maintain the `mautrix-telegram` module, so it's
  probably best to remove me from its list of maintainers.
  (Or I can submit that in a later pull request).
