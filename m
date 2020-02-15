From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Move ExecStartPre/ExecStopPost to preStart/postStop
Date: Sat, 15 Feb 2020 21:48:37 +0000
Message-ID: <80204.rc379858270@nixpkgs.nixlore.dev>
In-Reply-To: <80204.patch.c83cc9c36464@nixpkgs.nixlore.dev>
References: <80204@nixpkgs.nixlore.dev> <80204.patch.c83cc9c36464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80204#discussion_r379858270
X-GitHub-Login: danbst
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

it may be done prettier:
```nix
let # syntax highlight only

path = [ pkgs.docker ];
preStart = ''
  docker rm -rf ${name} || true
  ${optionalString (container.imageFile != null) ''
    docker load -i ${container.imageFile}
  ''}
'';
```
