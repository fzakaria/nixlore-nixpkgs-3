From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslog-ng: fix reload service
Date: Wed, 15 Aug 2018 22:45:49 +0000
Message-ID: <45078.rc210432729@nixpkgs.nixlore.dev>
In-Reply-To: <45078.patch.e4f458918669@nixpkgs.nixlore.dev>
References: <45078@nixpkgs.nixlore.dev> <45078.patch.e4f458918669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45078#discussion_r210432729
X-GitHub-Login: infinisil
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

Use
```nix
{
  PIDFile = pidFile;
  ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
}
```
instead

(And make sure to test)
