From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Thu, 28 Nov 2019 14:05:25 +0000
Message-ID: <54925.rc351796543@nixpkgs.nixlore.dev>
In-Reply-To: <54925.rc255351141@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.rc255351141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r351796543
X-GitHub-Login: adisbladis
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

Just to add, this should be a config option.
