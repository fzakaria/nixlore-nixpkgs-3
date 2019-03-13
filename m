From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Wed, 13 Mar 2019 00:38:08 +0000
Message-ID: <55179.rc264937664@nixpkgs.nixlore.dev>
In-Reply-To: <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r264937664
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,217 @@
> [...]
> +
> +  options.docker-containers = mkOption {
> +    default = {};
> +    type = types.attrsOf (types.submodule dockerContainer);
> +    description = "Docker containers to run as systemd services.";
> +  };
> +
> +  config = {

```suggestion
  config = mkIf (cfg != []) {
```
Without this docker will be enabled for everyone. Maybe, but I'm not sure, this should be disabled for declarative containers, which can be checked with `&& !config.boot.isContainer`. Maybe add a warning that docker containers don't work in declarative containers.
