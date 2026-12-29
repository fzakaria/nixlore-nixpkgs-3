From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 16:47:01 +0000
Message-ID: <608946.rc5088493033@nixpkgs.nixlore.dev>
In-Reply-To: <608946.rc5088199695@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.rc5088199695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5088493033
X-GitHub-Login: Guelakais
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

my bad. It should be `pkgs.writers.writeYAML`. not `pkgs.writers.write.writeYAML`. Sorry
