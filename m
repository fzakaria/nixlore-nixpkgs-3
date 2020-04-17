From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Fri, 17 Apr 2020 00:10:45 +0000
Message-ID: <84377.rc409919096@nixpkgs.nixlore.dev>
In-Reply-To: <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r409919096
X-GitHub-Login: danbst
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

yes, would be nice for this to be configurable. I had this replaced by
```
             # this configures such tomcat log files:
             # - catalina.log: contains all tomcat messages
             # - catalina.out: all System.out and System.err messages
             # catalina.log and catalina.out have no rotation, so logrotate must be used to limit files by size
             # (rumors on internet say tomcat crashes when log files are > 2G)

             handlers = 1catalina.org.apache.juli.AsyncFileHandler
             .handlers = 1catalina.org.apache.juli.AsyncFileHandler

             1catalina.org.apache.juli.AsyncFileHandler.level = FINE
             1catalina.org.apache.juli.AsyncFileHandler.directory = $\{catalina.base}/logs
             1catalina.org.apache.juli.AsyncFileHandler.rotatable = false
             1catalina.org.apache.juli.AsyncFileHandler.prefix = catalina
```
