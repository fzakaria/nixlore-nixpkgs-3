From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Thu, 19 Sep 2019 12:11:18 +0000
Message-ID: <68153.rc326138594@nixpkgs.nixlore.dev>
In-Reply-To: <68153.patch.4e24af1e0524@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.patch.4e24af1e0524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r326138594
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -0,0 +1,109 @@
> [...]
> +      documentation = [ "https://github.com/cri-o/cri-o" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${pkgs.cri-o}/bin/crio";
> +        ExecReload = "/bin/kill -s HUP $MAINPID";
> +        Environment= "PATH=/run/current-system/sw/bin:$PATH";

Is it necessary to add all system executables? This might mean that the service could work on some system configurations and not others.
