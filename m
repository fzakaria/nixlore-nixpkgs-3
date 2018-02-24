From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Sat, 24 Feb 2018 13:31:54 +0000
Message-ID: <35443.rc170421313@nixpkgs.nixlore.dev>
In-Reply-To: <35443.rc170421294@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev> <35443.rc170421294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#discussion_r170421313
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

Changing the logging scheme, should be probably guarded by `stateVersion`
