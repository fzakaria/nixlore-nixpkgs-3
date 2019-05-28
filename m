From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticmq-server-bin: init at 0.14.6
Date: Tue, 28 May 2019 05:53:37 +0000
Message-ID: <61734.rc287938420@nixpkgs.nixlore.dev>
In-Reply-To: <61734.rc287780632@nixpkgs.nixlore.dev>
References: <61734@nixpkgs.nixlore.dev> <61734.rc287780632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61734#discussion_r287938420
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/elasticmq-server-bin/default.nix b/pkgs/servers/elasticmq-server-bin/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +    # TODO: how to add extraArgs? currently workaround is to use JAVA_TOOL_OPTIONS environment to specify properties
> +    makeWrapper ${jre}/bin/java $out/bin/elasticmq-server \
> +      --add-flags "-jar $out/share/elasticmq-server/elasticmq-server.jar"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/softwaremill/elasticmq;

oh yeah, there is a little movement around this, sorry: https://github.com/NixOS/rfcs/pull/45
