From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/maintainer-list.nix: add PGP/GPG fingerprints
Date: Mon, 15 Oct 2018 16:13:00 +0000
Message-ID: <47663.rc225227650@nixpkgs.nixlore.dev>
In-Reply-To: <47663.patch.419ea86540a0@nixpkgs.nixlore.dev>
References: <47663@nixpkgs.nixlore.dev> <47663.patch.419ea86540a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47663#discussion_r225227650
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,21 +1,41 @@
> [...]
> +  Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
> +
> +  To get the required PGP/GPG values for a key run
> +  ```shell
> +  gpg --keyid-format 0xlong --fingerprint <email> | head -n 2
> +  ```
> +
> +  !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.

Probably self-evident, but maybe stipulate that the commit that adds a key be signed by that key?
