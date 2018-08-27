From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 20:59:44 +0000
Message-ID: <45638.rc213113631@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213101541@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213101541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213113631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,77 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the incron daemon.";
> +      };
> +
> +      allow = mkOption {
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;

Do you mean an empty deny? But you are right according to the [man page](https://github.com/ar-/incron/blob/1eedfbc9b318372efd119fd17f4abdbde561a53d/incrond.8#L18). You should probably mention it in the option description.
