From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 12:57:11 +0000
Message-ID: <85933.rc414554972@nixpkgs.nixlore.dev>
In-Reply-To: <85933.rc414544302@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.rc414544302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r414554972
X-GitHub-Login: adisbladis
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

I agree with that. I've renamed the variable to `dependsOn` and removed the recursive attrset.
