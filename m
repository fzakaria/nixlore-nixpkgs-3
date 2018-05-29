From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Tue, 29 May 2018 17:14:01 +0000
Message-ID: <33673.rc191503952@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.22ef965da38c@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.22ef965da38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r191503952
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +  config = mkMerge [
> +    (mkIf cfg.enable  {
> +      systemd.services.jupyter = {
> +        description = "Jupyter development server";
> +
> +        wantedBy = [ "multi-user.target" ];
> +
> +        path = [ pkgs.bash ]; # needed for sh in cell magic to work

Have you considered patching `notebook` to hardcode `bash`?
