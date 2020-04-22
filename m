From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Wed, 22 Apr 2020 20:21:09 +0000
Message-ID: <85043.rc413302181@nixpkgs.nixlore.dev>
In-Reply-To: <85043.rc413291358@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev> <85043.rc413291358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#discussion_r413302181
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -724,14 +728,15 @@ in
> [...]
>            Group = cfg.group;
>            Type = "forking";
>            PIDFile = "${runtimeDir}/httpd.pid";
>            Restart = "always";
>            RestartSec = "5s";
>            RuntimeDirectory = "httpd httpd/runtime";
>            RuntimeDirectoryMode = "0750";
> +          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

If the `service` runs as `wwwrun` then they should be no need for `CapabilityBoundingSet`. If the service runs a `root` (using `wwwrun` for children processes) it seems likely the sysadmin likely has needs we can't anticipate and using `CapabilityBoundingSet` might be overstepping. I really want to make it easy for a sysadmin to keep the current (and distro standard) behavior for `httpd` if they need to.

@flokli any thoughts on that?
