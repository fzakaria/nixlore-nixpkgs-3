From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Fri, 17 Apr 2020 00:13:38 +0000
Message-ID: <84377.rc409919994@nixpkgs.nixlore.dev>
In-Reply-To: <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r409919994
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat/default.nix b/nixos/modules/services/web-servers/tomcat/default.nix
> @@ -0,0 +1,480 @@
> [...]
> +      name = "Catalina";
> +    } // optionalAttrs (builtins.length vhosts == 1) {
> +      defaultHost = (head vhosts).hostName;
> +    };
> +
> +    services.tomcat.extraConfig = ''
> +      <Listener className="org.apache.catalina.startup.VersionLoggerListener" />
> +      <Listener className="org.apache.catalina.core.AprLifecycleListener" SSLEngine="on" />

actually, I had this specific line removed in my config:
```
              # disable tomcat native library (we don't want use tomcat as web server)
              sed -i '/<Listener className="org.apache.catalina.core.AprLifecycleListener" SSLEngine="on" \/>/d' $out/conf/server.xml
```
AFAIK the only reason to do this was to remove some warnings from logs.
