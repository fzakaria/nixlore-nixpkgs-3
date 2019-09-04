From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 09:26:11 +0000
Message-ID: <65397.rc320660534@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309776467@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309776467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r320660534
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +          The password corresponding to <option>database.user</option>.
> +          Warning: this is stored in cleartext in the Nix store!
> +          Use <option>database.passwordFile</option> instead.
> +        '';
> +      };
> +
> +      passwordFile = mkOption {
> +        type = nullOr path;

Well actually, I seem to have spread misinformation, see https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-520146519

`types.path` isn't in any way securer than `types.str`
