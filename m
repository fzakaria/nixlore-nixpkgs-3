From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Sun, 10 May 2020 01:13:27 +0000
Message-ID: <84377.rc422567874@nixpkgs.nixlore.dev>
In-Reply-To: <84377.rc409919994@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.rc409919994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r422567874
X-GitHub-Login: aanderse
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

I'm going to look into this a bit more, but for starters I have made a `listeners` option of type `list` to declore `<Listener>` elements, allowing for much finer control if desired. As you mention a simple fix would be to conditionally add this depending on whether `tomcat-native` has been included.
