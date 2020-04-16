From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 16 Apr 2020 07:53:15 +0000
Message-ID: <84783.rc409353255@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r409353255
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      after = mkIf cfg.docker [ "docker.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        # Taken from https://github.com/rancher/k3s/blob/v1.17.4+k3s1/contrib/ansible/roles/k3s/node/templates/k3s.service.j2
> +        Type = "notify";
> +        KillMode = "process";
> +        Delegate = "yes";
> +        LimitNOFILE = "infinity";

Not sure we want infinity everywhere. Is it required to make k3s working? A user really wanting this could still override these values.
So, if this is not strictly required, could you remove all these `infinity` values?
