From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 06 Mar 2019 08:00:42 +0000
Message-ID: <56922.rc262826629@nixpkgs.nixlore.dev>
In-Reply-To: <56922.patch.a978d3dcd2aa@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.patch.a978d3dcd2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r262826629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,94 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network.target" ];
> +      after = ["network.target" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${cfg.package}/bin/knotd --config=${knotConfCheck configFile} --socket=${socketFile} ${concatStringsSep " " cfg.extraArgs}";
> +        ExecReload = "${cfg.package}/bin/knotc --config=${knotConfCheck configFile} --socket=${socketFile} reload";

Why not simplify at least the knotc line by using the wrapped one?
_I'll look at the whole expression a bit more, later; I'm upstream for knot-resolver._
