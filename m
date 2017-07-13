From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osquery: init at 2.5.2
Date: Thu, 13 Jul 2017 07:09:44 +0000
Message-ID: <27347.rc127142499@nixpkgs.nixlore.dev>
In-Reply-To: <27347.rc127141580@nixpkgs.nixlore.dev>
References: <27347@nixpkgs.nixlore.dev> <27347.rc127141580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27347#discussion_r127142499
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    systemd.services.osqueryd = {
> +      description = "The osquery Daemon";
> +      after = [ "network.target" "syslog.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.osquery ];
> +      preStart = ''
> +        mkdir -p ${escapeShellArg cfg.loggerPath}

That's not what it looks like:

    nix-repl> lib.escapeShellArg "this is a test"
    "'this is a test'"

Note, specifically, the inner single quotes (`'`).
