From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:52:19 +0000
Message-ID: <602901.rc4971394326@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965096954@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965096954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971394326
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I removed the whole second sentence. Please let me know if I should reinstate the service part.
