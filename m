From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Wed, 13 Jun 2018 09:28:17 +0000
Message-ID: <40399.rc195014303@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r195014303
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -0,0 +1,205 @@
> [...]
> +  // cfg.extraConfig;
> +
> +  makeConfigDir = entries: mapAttrsToList (name: conf: {
> +    source = pkgs.writeText (baseNameOf name) (builtins.toJSON conf);
> +    target = "datadog-agent/" + name;
> +  }) (filterAttrs (name: conf: conf != null) entries);
> +
> +  etcfiles = makeConfigDir

The module in its current form lets users specify the configuration in the structure expected by Datadog directly (i.e. there's no "fancy" translations from a setting to monitor a list of URLs to `http` checks) - that's good because it doesn't introduce another extra layer that needs to be learned.

However, I think it'd be nicer if arbitrary check configurations could be added more easily instead of having a fixed set of supported check configurations here. Currently one needs to link them via `environment.etc` in addition and then extend the restart trigger of the agent's unit.

A suggestion would be to accept an attribute set of configurations & their structure, for example like this:

```nix
services.datadog-agent.configs = {
  http_check = {
    init_config = null;
    instances = [
      # ... and so on
    ];
  };

  disk = {
    # you get the gist of it
  };
};
```

The straightforward way to implement it would be to link those to `conf.d/${key}.yaml`, but I see that some checks have their own `.d` folder - is that required? If yes, the config attribute set could probably use the whole relative path from `conf.d/` as the base as its key.

Does this make sense? :)
