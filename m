From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Wed, 10 Jan 2018 13:16:45 +0000
Message-ID: <33673.rc160673138@nixpkgs.nixlore.dev>
In-Reply-To: <33673.r87829714@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.r87829714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r160673138
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter.nix b/nixos/modules/services/development/jupyter.nix
> @@ -0,0 +1,236 @@
> [...]
> +            '';
> +          };
> +
> +          env = mkOption {
> +            type = types.package;
> +            default = (pkgs.python36.withPackages (
> +              pythonPackages: with pythonPackages; [
> +                notebook

`ipykernel` should be sufficient as the `notebook` should already be offered by this service
