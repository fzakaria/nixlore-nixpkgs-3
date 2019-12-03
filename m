From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 03 Dec 2019 09:46:54 +0000
Message-ID: <71328.rc353074288@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r353074288
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,26 @@
> [...]
> +        A list of named network namespaces to create.
> +      '';
> +    };
> +  };
> +  config.systemd.services = builtins.listToAttrs (map (netns: {
> +    name = "network-namespace-${netns}";
> +    value = {
> +      description = "network namespace: ${netns}";

```suggestion
      description = "Network Namespace: ${netns}";
```
