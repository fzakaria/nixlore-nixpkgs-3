From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Tue, 28 Jan 2020 20:27:43 +0000
Message-ID: <78366.rc372038233@nixpkgs.nixlore.dev>
In-Reply-To: <78366.rc371866719@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.rc371866719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r372038233
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-containers.nix b/nixos/tests/docker-containers.nix
> @@ -1,20 +1,21 @@
> [...]
>        {
>          virtualisation.docker.enable = true;
>  
> -        virtualisation.dockerPreloader.images = [ pkgs.dockerTools.examples.nginx ];
> -
>          docker-containers.nginx = {
>            image = "nginx-container";
> +          imageFile = pkgs.dockerTools.examples.nginx

thanks for your work :heart:
