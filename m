From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] The systemd unit for k3s should differ between agents and servers
Date: Wed, 22 Apr 2020 21:28:51 +0000
Message-ID: <85813.rc413346067@nixpkgs.nixlore.dev>
In-Reply-To: <85813.patch.41a95b1b7d88@nixpkgs.nixlore.dev>
References: <85813@nixpkgs.nixlore.dev> <85813.patch.41a95b1b7d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85813#discussion_r413346067
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -81,8 +81,8 @@ in
>        after = mkIf cfg.docker [ "docker.service" ];
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
> -        # Taken from https://github.com/rancher/k3s/blob/v1.17.4+k3s1/contrib/ansible/roles/k3s/node/templates/k3s.service.j2
> -        Type = "notify";
> +        # Extracted from the content served at https://get.k3s.io

```suggestion
        # See https://github.com/rancher/k3s/blob/dddbd16305284ae4bd14c0aade892412310d7edc/install.sh#L197
```
