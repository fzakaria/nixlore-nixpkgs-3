From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslog-ng: fix reload service
Date: Thu, 16 Aug 2018 04:52:37 +0000
Message-ID: <45078.rc210476380@nixpkgs.nixlore.dev>
In-Reply-To: <45078.rc210432729@nixpkgs.nixlore.dev>
References: <45078@nixpkgs.nixlore.dev> <45078.rc210432729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45078#discussion_r210476380
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
> @@ -88,7 +88,7 @@ in {
>          StandardOutput = "null";
>          Restart = "on-failure";
>          ExecStart = "${cfg.package}/sbin/syslog-ng ${concatStringsSep " " syslogngOptions}";
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP ${pidFile}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP `${pkgs.coreutils}/bin/cat ${pidFile}`";

Both options worked for me.
