From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 15:33:49 +0000
Message-ID: <602901.rc4964651301@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.f95c62938f46@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.f95c62938f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4964651301
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217153349.RJvo-clODyFEpGbUj0cUGqQOraOzzS_-hfmTrWu8OW8@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -19,6 +19,11 @@
>    It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
>    See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
> 
> +- `hans` has been updated from 1.1 to 2.0.0, a rewrite in Rust that stays compatible with 1.1 clients and servers.
> +  A passphrase is now required, and it is no longer accepted with `-p`; use `--passphrase-file` or the `HANS_PASSPHRASE` environment variable.

maybe we could reword this a bit clearer, and target it more towards the nix specific changes, e.g.:
```
Passphrases cannot be passed via `-p` anymore, instead use `services.hans.server.passwordFile` and `services.hans.client.<name>.passwordFile`.
```
