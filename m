From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Wed, 11 Dec 2019 07:42:54 +0000
Message-ID: <54925.rc356441595@nixpkgs.nixlore.dev>
In-Reply-To: <54925.rc255351078@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.rc255351078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r356441595
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +      [registries.search]
> +      registries = ['docker.io', 'registry.fedoraproject.org', 'quay.io', 'registry.access.redhat.com', 'registry.centos.org']
> +    '';
> +
> +    environment.etc."containers/policy.json".text = ''
> +    {
> +      "default": [
> +        { "type": "insecureAcceptAnything" }

Also, what about using `builtins.toJSON` to make the file typo-free, as syntax would at least be checked at compile time.
