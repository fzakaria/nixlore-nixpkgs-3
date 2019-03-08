From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: minor module fixes
Date: Fri, 08 Mar 2019 00:58:14 +0000
Message-ID: <56589.rc263631715@nixpkgs.nixlore.dev>
In-Reply-To: <56589.patch.80c4fd4f8570@nixpkgs.nixlore.dev>
References: <56589@nixpkgs.nixlore.dev> <56589.patch.80c4fd4f8570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56589#discussion_r263631715
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -10,7 +10,7 @@ let
>      kind = "Config";
>      clusters = [{
>        name = "local";
> -      cluster.certificate-authority = cfg.caFile;
> +      cluster.certificate-authority = if (hasAttr "caFile" conf) then conf.caFile else cfg.caFile;

Same as just `conf.caFile or cfg.caFile`
