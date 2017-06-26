From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Mon, 26 Jun 2017 20:53:36 +0000
Message-ID: <26350.rc124118353@nixpkgs.nixlore.dev>
In-Reply-To: <26350.patch.401983178151@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev> <26350.patch.401983178151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#discussion_r124118353
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dd-agent/dd-agent.nix b/nixos/modules/services/monitoring/dd-agent/dd-agent.nix
> @@ -15,102 +15,48 @@ let
>      collector_log_file: /var/log/datadog/collector.log
>      forwarder_log_file: /var/log/datadog/forwarder.log
>      dogstatsd_log_file: /var/log/datadog/dogstatsd.log
> -    pup_log_file:       /var/log/datadog/pup.log
> +    jmxfetch_log_file:  /var/log/datadog/jmxfetch.log

Please provide a variable for the /var/log/datadog directory. Having a default is fine.
