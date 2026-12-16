From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Wed, 16 Dec 2026 21:52:07 +0000
Message-ID: <600960.r6381068652@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#pullrequestreview-6381068652
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216215207.FcUKnWkjq8wKi4eFzRi0FRYkuUedjHvNizEQF36lPXQ@z>

I agree with @tioan's suggestion for the NixOS test.

After reading https://pocket-id.org/docs/setup/upgrade-to-v3, I think only the environment variable changes may need extra changes in the module.
There were some renamed variables:
- `AUTO_CREATE_OIDC_CLIENT_SECRET` -> `AUTO_CREATE_CLIENT_SECRET`
- `EMAIL_VERIFICATION_ENABLED` -> `EMAIL_VERIFICATION`
- `EMAIL_ONE_TIME_ACCESS_AS_UNAUTHENTICATED_ENABLED` -> `EMAIL_LOGIN_CODES` and the value changed: `true` -> `enabled`

And some were removed:
- `ACCENT_COLOR`
- `EMAIL_ONE_TIME_ACCESS_AS_ADMIN_ENABLED`

These were also removed, but they are needed at the first start for the migration:
- `EMAIL_LOGIN_NOTIFICATION_MODE`
- `EMAIL_LOGIN_NOTIFICATION_ENABLED`
- `EMAIL_API_KEY_EXPIRATION_ENABLED`

The `DB_CONNECTION_STRING` semantic changed for SQLite: instead of setting it to a file path, only the directory path is needed. We could check this with `lib.hasSuffix ".db"` and add a warning.

The above renames and removals could be added to `config.warnings`, while it doesn't cover everything it should notify most affected people of the major upgrade.

I tested this PR with my instance, the migration was successful, basic functionality works. There's also a new cache directory next to data, which got created in `/var/lib/pocket-id/cache`, no changes needed for this in the module.
