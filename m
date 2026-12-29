From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 16:20:30 +0000
Message-ID: <608946.rc5088199695@nixpkgs.nixlore.dev>
In-Reply-To: <608946.patch.e0010799c3a8@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.patch.e0010799c3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5088199695
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162030.gyzPDtHwchEdwERuew1ywvybXepauqI9PgQotb-vHAk@z>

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

```suggestion
                sed '1{/^%YAML 1\.1$/d;}' ${pkgs.writers.write.writeYAML name value} > "$out"
```
Additionally please replace the `sed` with a `substituteInPlace`. nix writers are documented [here](https://nixos.wiki/wiki/Nix-writers). You can find `writeYAML` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/data.nix).
