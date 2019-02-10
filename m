From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Sun, 10 Feb 2019 19:15:09 +0000
Message-ID: <54925.rc255351141@nixpkgs.nixlore.dev>
In-Reply-To: <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r255351141
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +      # pause
> +      pause_image = "k8s.gcr.io/pause:3.1"
> +      pause_command = "/pause"
> +    '';
> +
> +    environment.etc."containers/registries.conf".text = ''
> +      [registries.search]
> +      registries = ['docker.io', 'registry.fedoraproject.org', 'quay.io', 'registry.access.redhat.com', 'registry.centos.org']

I don't think users need all of these registries by default. Maybe `docker.io` would be sufficient.
