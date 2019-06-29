From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] matrix-appservice-irc: init at 0.12.0
Date: Sat, 29 Jun 2019 16:43:50 +0000
Message-ID: <62864.rc298804778@nixpkgs.nixlore.dev>
In-Reply-To: <62864.patch.6e74d80d800d@nixpkgs.nixlore.dev>
References: <62864@nixpkgs.nixlore.dev> <62864.patch.6e74d80d800d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62864#discussion_r298804778
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +          Secret tokens should be specified using <option>environmentFile</option>
> +          instead of this world-readable attribute set.
> +        '';
> +      };
> +
> +      localpart = mkOption {
> +        type = types.string;

`types.string` is deprecated (it concats multiple values if `localpart` is set by multiple modules) similar to `types.lines` (which concats with `\n`), `types.str` should be used as it allows only one value (that can be forcefully modified with `mkForce`).
