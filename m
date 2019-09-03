From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 03 Sep 2019 08:14:55 +0000
Message-ID: <56411.rc320143194@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc319726890@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc319726890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r320143194
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +        options = {
> +          cmd = mkOption {
> +            type = types.string;
> +            description = "Command or script to run inside the container";
> +          };
> +
> +          mounts = mkOption {
> +            type = with types; attrsOf (attrsOf path);

Check the latest commit, I made mounts a submodule and took the chance to document all the options a bit.

Also the defaults are chosen to be easy for simple bind mounts, which is probably gonna be most people's use case
