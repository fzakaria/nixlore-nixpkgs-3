From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Fri, 27 Mar 2020 10:42:58 +0000
Message-ID: <83104.rc399176198@nixpkgs.nixlore.dev>
In-Reply-To: <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r399176198
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -192,50 +192,132 @@ in
> [...]
> +                The username to log in as on the remote host. This user must be
> +                able to log in and run nix commands non-interactively. It must
> +                also be privileged to build derivations, so must be included in
> +                <option>nix.trustedUsers</option>.
> +              '';
> +            };
> +            sshKey = mkOption {
> +              type = types.str;

Should be `type = types.nullOr types.str;`.
