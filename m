From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Wed, 30 Dec 2026 17:56:30 +0000
Message-ID: <608946.rc5101276248@nixpkgs.nixlore.dev>
In-Reply-To: <608946.rc5088199695@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.rc5088199695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5101276248
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -30,7 +30,22 @@ let
> [...]
> +          in
> +          format
> +          // {
> +            generate =
> +              name: value:
> +              pkgs.runCommand name { } ''
> +                # K3s cannot parse the YAML 1.1 version directive.
> +                sed '1{/^%YAML 1\.1$/d;}' ${format.generate name value} > "$out"

This was fine, I prefer `format.generate` tbh
