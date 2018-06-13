From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Wed, 13 Jun 2018 09:45:25 +0000
Message-ID: <40399.rc195019729@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r195019729
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -0,0 +1,205 @@
> [...]
> +  ddConf = {
> +    dd_url              = "https://app.datadoghq.com";
> +    skip_ssl_validation = "no";
> +    api_key             = "";
> +    collector_log_file  = "/var/log/datadog/collector.log";
> +    forwarder_log_file  = "/var/log/datadog/forwarder.log";
> +    dogstatsd_log_file  = "/var/log/datadog/dogstatsd.log";
> +    pup_log_file        = "/var/log/datadog/pup.log";

One more thought: Most service logs on NixOS go into `journald` due to the use of systemd. Having services write logs onto disk sort of "unexpectedly" can be a bit surprising.

I don't have a strong opinion on this but it may be sensible to configure these logs to go into `journald` instead.
