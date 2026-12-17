From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:08:30 +0000
Message-ID: <602901.rc4965096954@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.2a44c01e7619@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.2a44c01e7619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4965096954
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217160830.KkmUSNa0m_4RQI9teR_4Zc0pHC1hJDZdH1nfkf0w8_Q@z>

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -1,151 +1,248 @@
> [...]
> +  };
> +
> +  passwordFileOption = lib.mkOption {
> +    type = lib.types.str;
> +    example = "/run/secrets/hans";
> +    description = ''
> +      File that contains the passphrase shared by client and server. It is
> +      passed to the service as a systemd credential, so it only needs to be

`service` -> `services`
also i would once again skip the root part, since it's the default behaviour.
