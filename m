From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Move ExecStartPre/ExecStopPost to preStart/postStop
Date: Sat, 15 Feb 2020 22:13:13 +0000
Message-ID: <80204.rc379859518@nixpkgs.nixlore.dev>
In-Reply-To: <80204.rc379858270@nixpkgs.nixlore.dev>
References: <80204@nixpkgs.nixlore.dev> <80204.rc379858270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80204#discussion_r379859518
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -211,6 +211,10 @@ let
>      after = [ "docker.service" "docker.socket" ] ++ mkAfter;
>      requires = after;
>  
> +    preStart = concatStringsSep "\n" (["${pkgs.docker}/bin/docker rm -f ${name} || true"] ++
> +                                      (optional (container.imageFile != null) "${pkgs.docker}/bin/docker load -i ${container.imageFile}"));

I suppose the purpose of putting docker in the path here would be so any extra commands added by users of the module can just call `docker` and not need to spell out the exact store path.  Might as well go in this PR, I guess?
