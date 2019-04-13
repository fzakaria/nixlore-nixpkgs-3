From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sat, 13 Apr 2019 03:43:31 +0000
Message-ID: <59368.rc275103377@nixpkgs.nixlore.dev>
In-Reply-To: <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275103377
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,150 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    users.users."tox-node" = {
> +      description = "Tox node daemon user";
> +      uid = config.ids.uids.tox-bootstrapd;
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${homeDir}' 0700 tox-node tox-node - -"

Please use `systemd.services.tox-node.serviceConfig.StateDirectory = "tox-node";` instead. Only prefer to use `systemd.tmpfiles.rules` instead of [`StateDirectory`, `LogsDirectory`, etc...](https://www.freedesktop.org/software/systemd/man/systemd.exec.html) when you need the added flexibility.
