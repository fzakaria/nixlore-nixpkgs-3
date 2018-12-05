From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Wed, 05 Dec 2018 01:48:18 +0000
Message-ID: <51306.rc238906160@nixpkgs.nixlore.dev>
In-Reply-To: <51306.rc238550103@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.rc238550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238906160
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +      enable = mkEnableOption "CockroachDB Server";
> +
> +      listen = addressOption "intra-cluster communication" 26257;
> +
> +      http = addressOption "http-based Admin UI" 8080;
> +
> +      locality = mkOption {
> +        type = types.nullOr types.str;

Damn, just missed this comment! I just simplified things a bit in 2a2255409265c070d8a3d9a00172452a468aa1ff based on your other comments. I'll submit a follow up with this attribute change, too, since a typed version is much nicer.
