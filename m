From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Tue, 12 May 2020 01:17:01 +0000
Message-ID: <84377.rc423407859@nixpkgs.nixlore.dev>
In-Reply-To: <84377.rc409919096@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.rc409919096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r423407859
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat/default.nix b/nixos/modules/services/web-servers/tomcat/default.nix
> @@ -0,0 +1,480 @@
> [...]
> +      </Service>
> +    </Server>
> +  '';
> +
> +  # TODO: write a custom logging.properties file i guess
> +  # https://github.com/GoogleCloudPlatform/tomcat-runtime/pull/28/files
> +  loggingProperties = pkgs.writeText "logging.properties" ''
> +    handlers = java.util.logging.ConsoleHandler

Now fully configurable, but defaults to logging everything except access logs to `journald` :+1:
