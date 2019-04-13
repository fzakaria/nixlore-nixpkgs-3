From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sat, 13 Apr 2019 11:14:03 +0000
Message-ID: <59368.rc275114398@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275103243@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275103243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275114398
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,150 @@
> [...]
> +      description = "Tox Node";
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkg}/bin/tox-node config ${configFile}";
> +        User = "tox-node";

@suhr I assume the tox keyfile is protected as far as permissions go? Only root can read this file?

*If* so then the root user is still free to backup the keyfile pretty much the same way as if a regular user was used.
