From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Sat, 13 Apr 2019 11:51:13 +0000
Message-ID: <59368.rc275115395@nixpkgs.nixlore.dev>
In-Reply-To: <59368.rc275103243@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.rc275103243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275115395
X-GitHub-Login: suhr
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

All right, let's try `DynamicUser`.
