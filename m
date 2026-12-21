From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 14:55:29 +0000
Message-ID: <593588.rc5003065646@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5003065646
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221145529.R0BeUtvrA5ZYhOIKKfMRQw5SPOLTQ__qXV0CECxvB8U@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.md b/nixos/modules/services/misc/cleanuparr.md
> @@ -0,0 +1,96 @@
> [...]
> +}
> +```
> +
> +Each attribute of {option}`services.cleanuparr.settings` becomes an environment variable of the same name, matching the variables in the upstream documentation. Attributes set to `null` are omitted. The module declares and validates common variables, such as `PORT`, `BIND_ADDRESS`, `BASE_PATH` and the database variables, and passes any other attribute through unchecked.
> +
> +Values in `settings` take precedence over the variables the module sets.
> +
> +`settings` values end up in the world-readable Nix store. Put secrets in a file and point {option}`services.cleanuparr.environmentFile` at it. systemd reads that file at runtime, and Nix does not validate its contents.

```suggestion
`settings` values end up in the world-readable Nix store. Put secrets in a file and point {option}`services.cleanuparr.environmentFile` at it. Systemd reads that file at runtime, and Nix does not validate its contents.
```
