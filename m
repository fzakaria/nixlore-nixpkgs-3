From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Mon, 14 May 2018 18:44:39 +0000
Message-ID: <40399.rc188057700@nixpkgs.nixlore.dev>
In-Reply-To: <40399.rc187888225@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.rc187888225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r188057700
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
> @@ -188,50 +257,71 @@ in {
> [...]
> +      # dogstatsd is a separate process in dd-agent v5, but integrated
> +      # into datadog-agent v6.
> +      dogstatsd = mkIf (!newDog) (makeService {
> +        description = "Datadog statsd";
> +        serviceConfig = {
> +          ExecStart = "${cfg.package}/bin/dogstatsd";
> +          Type = "forking";
> +          PIDFile = "/tmp/dogstatsd.pid";

There are established locations for this stuff indeed. `/tmp` is not the right location.

For my use case this kind of security is not important, but for some people it might be.
