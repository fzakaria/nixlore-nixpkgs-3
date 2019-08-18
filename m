From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cadvisor: allow passing custom arguments
Date: Sun, 18 Aug 2019 22:58:37 +0000
Message-ID: <66855.rc315006183@nixpkgs.nixlore.dev>
In-Reply-To: <66855.patch.944a3a0dfc9c@nixpkgs.nixlore.dev>
References: <66855@nixpkgs.nixlore.dev> <66855.patch.944a3a0dfc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66855#discussion_r315006183
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
> @@ -112,6 +122,7 @@ in {
>              -logtostderr=true \
>              -listen_ip="${cfg.listenAddress}" \
>              -port="${toString cfg.port}" \
> +            ${concatStringsSep " " cfg.extraOptions} \

You should use `lib.escapeShellArgs` here to make sure everything gets quoted correctly (I think even including multiline stuff)
