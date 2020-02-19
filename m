From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Wed, 19 Feb 2020 03:44:14 +0000
Message-ID: <78373.rc381062712@nixpkgs.nixlore.dev>
In-Reply-To: <78373.patch.e242eccb0b79@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.patch.e242eccb0b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r381062712
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -240,22 +255,18 @@ in
>              KillMode = "mixed";
>            };
>        };
> +  });
>  
> -    assertions = [
> +  config.assertions = mapAgents (name: cfg: [
>        { assertion = cfg.hooksPath == hooksDir || all (v: v == null) (attrValues cfg.hooks);

```suggestion
      { assertion = cfg.hooksPath == (hooksDir cfg) || all (v: v == null) (attrValues cfg.hooks);
```
