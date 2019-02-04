From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 18:37:52 +0000
Message-ID: <55179.rc253590971@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc253409414@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc253409414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253590971
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,84 @@
> [...]
> +    { name, config, ... }: {
> +
> +      options = {
> +        image = mkOption {
> +          type = types.str;
> +          description = "Docker image to run.";
> +        };
> +        args = mkOption {

aha right! I was mentally following the Kubernetes container API spec, having forgotten Docker's :-P
