From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Wed, 13 Jun 2018 09:42:19 +0000
Message-ID: <40399.rc195018680@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.924016f45f0f@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.924016f45f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r195018680
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
> @@ -0,0 +1,66 @@
> [...]
> +    mongo = buildIntegration {
> +      pname = "mongo";
> +      propagatedBuildInputs = with self; with python.pkgs; [ datadog_checks_base pymongo ];
> +    };
> +
> +  });
> +
> +in fix' (extends overrides packages)

If I read this correctly the use of `fix'` is mostly to refer to `datadog_checks_base` recursively, right?

If I wanted to extend this with, say, the `ntp` integration, it isn't immediately obvious how I could reference `buildIntegration` when passing in `overrides`.

If there's a way to easily "enable" building of more integrations from the `integrations-core` repository I think it'd be great if this file had some comments explaining the reasoning and a usage example.

Maybe an alternative way is again to resort to a simple attribute set argument where `key :: IntegrationName`, where that `IntegrationName` is the `pname` of an integration in the `integrations-core` repository and `value:: [Package] -> [Package]`, which would practically be a filter for the integrations Python dependencies, for example:

```nix
pkgs.datadog-integrations-core {
  # core integrations built in addition to the defaults:
  coreIntegrations = {
    "ntp" = (pythonPkgs: []); # no extra dependencies
    "riak" = (pythonPkgs: [ pythonPkgs.httplib2 ]); # one extra dependency
  };

  # plus similar to the existing overrides arbitrary new integrations
  # (e.g. user-supplied ones):
  extraIntegrations = [ my-great-integration ];
};
```

Which could then be processed like so for the `coreIntegrations`: 

```nix
integrations = [ disk network postgres nginx mongo ] ++
  lib.mapAttrs (pname: fdeps: buildIntegration {
    inherit pname;
    propagatedBuildInputs = [ datadog_checks_base ] ++ (fdeps python.pkgs);
  }) cfg.coreIntegrations;
```

With `datadog_checks_base` declared in the `let`-binding outside of the returned attribute set (and maybe also inherited into it for convenience when building custom integrations).
