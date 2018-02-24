From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Sat, 24 Feb 2018 13:31:16 +0000
Message-ID: <35443.rc170421294@nixpkgs.nixlore.dev>
In-Reply-To: <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev> <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#discussion_r170421294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -275,94 +292,80 @@ in
> [...]
> +        User = cfg.user;
> +        Environment=[
> +          "CATALINA_BASE=${cfg.baseDir}"
> +          "CATALINA_PID=/run/tomcat/tomcat.pid"
> +          "JAVA_HOME=${cfg.jdk}"
> +          "CATALINA_OPTS=${cfg.catalinaOpts}"
> +          "ERRFILE=SYSLOG"
> +          "OUTFILE=SYSLOG"

It would be nice to log to journald by default instead of log files, 
but I also see why people want to have log files per vhost. 
Access log is set in the module a the moment. So maybe that should be disabled unless requested.
