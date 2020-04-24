From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 12:50:56 +0000
Message-ID: <85933.rc414550937@nixpkgs.nixlore.dev>
In-Reply-To: <85933.rc414544302@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.rc414544302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r414550937
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -208,21 +208,22 @@ let
>      mkAfter = map (x: "docker-${x}.service") container.dependsOn;
>    in rec {
>      wantedBy = [] ++ optional (container.autoStart) "multi-user.target";
> -    after = [ "docker.service" "docker.socket" ] ++ mkAfter;
> +    after = mkAfter;
>      requires = after;

Yeah, `mkAfter` name is confusing.
