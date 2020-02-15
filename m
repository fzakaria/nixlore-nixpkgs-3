From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Move ExecStartPre/ExecStopPost to preStart/postStop
Date: Sat, 15 Feb 2020 22:05:12 +0000
Message-ID: <80204.rc379859098@nixpkgs.nixlore.dev>
In-Reply-To: <80204.rc379858270@nixpkgs.nixlore.dev>
References: <80204@nixpkgs.nixlore.dev> <80204.rc379858270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80204#discussion_r379859098
X-GitHub-Login: CRTified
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

Yes, that looks way cleaner. I just wanted to keep the changes minimal by only moving the values around. Do you think I should add docker to the path with this PR or is it better to do so it in a separate PR?
