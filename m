From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komodo: 2.3.4 -> 2.4.0, nixos/komodo-periphery: remove passkeyFiles
Date: Tue, 15 Dec 2026 04:01:31 +0000
Message-ID: <602619.rc4924052326@nixpkgs.nixlore.dev>
In-Reply-To: <602619.patch.d5b05ce1926d@nixpkgs.nixlore.dev>
References: <602619@nixpkgs.nixlore.dev> <602619.patch.d5b05ce1926d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602619#discussion_r4924052326
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215040131.bPrzvIjXyG7nL66XWzwFX5rzrMWj9omFb9QlMAL4iYY@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -40,6 +40,8 @@
>  
>  - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
>  
> +- `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` no longer has any effect. Configure `services.komodo-periphery.auth.corePublicKeys` instead. On first start, Core encrypts the data it stores in its database, and Core and Periphery add a post-quantum key to their private key files. Komodo 2.3 cannot read either change. Back up the database and the private key files before upgrading. To roll back to Komodo 2.3, restore both backups. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.

> `services.komodo-periphery.passkeyFiles` no longer has any effect

Should be a `lib.mkRemovedOptionModule` in the corresponding NixOS module.

---

I don't know what to do about the key migration, but ... maybe it's fine. You're the maintainer so I'm deferring this to you.
