From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mautrix: unify bridge modules
Date: Sat, 12 Dec 2026 12:39:00 +0000
Message-ID: <581772.rc4898517129@nixpkgs.nixlore.dev>
In-Reply-To: <581772.patch.4e5d77b21fd4@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev> <581772.patch.4e5d77b21fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#discussion_r4898517129
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212123900.iUlqModj01wWa_0_Lf2Me0rI1moPPaReRfT7OkPt2s4@z>

> diff --git a/nixos/modules/services/matrix/mautrix/telegram.md b/nixos/modules/services/matrix/mautrix/telegram.md
> @@ -0,0 +1,43 @@
> [...]
> +existing database. Verify the migration before starting the packaged bridge:
> +Go releases starting with 26.10 cannot migrate the Python database.
> +
> +Port the migrated settings to NixOS: use `settings.network` for MTProto
> +credentials and `settings.database` for the database connection. Preserve the
> +original encryption pickle key if encryption was enabled. The Go module uses
> +`config.yaml`, not the old `config.json`. Archive the old configuration
> +securely after verifying the migration; moving it does not migrate the database.

Nit: IME how-tos are easier to read when you have one bullet point per migration step
