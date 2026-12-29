From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 29 Dec 2026 03:14:18 +0000
Message-ID: <553735.c8172707648@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-8172707648
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Guelakais's review:
- `mkToggleOption` is `let`-bound (private), not exported (my bad for putting a nixdoc comment on an internal helper though)
- `mkEnableOption`'s description wasn't changed (`"Whether to enable ${name}."`), and `"${name} is enabled"` doesn't fit NixOS option doc style (see https://github.com/NixOS/nixpkgs/pull/553735#discussion_r3799313211)

That aside, closing this. `mkEnableOption` vs `mkEnabledOption` is too easy to mix up, and module-system maintainers clearly don't want another `mkOption` wrapper in `lib` (same as #94983).
