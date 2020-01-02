From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: make all dependencies explicit
Date: Thu, 02 Jan 2020 01:47:21 +0000
Message-ID: <47728.rc362356237@nixpkgs.nixlore.dev>
In-Reply-To: <47728.patch.731fd975be63@nixpkgs.nixlore.dev>
References: <47728@nixpkgs.nixlore.dev> <47728.patch.731fd975be63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47728#discussion_r362356237
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
> @@ -14,23 +15,39 @@ stdenv.mkDerivation rec {
> [...]
>    outputs = [ "out" "man" "doc" ];
>  
>    installFlags = "PREFIX=$(out) RMQ_ERLAPP_DIR=$(out)";
>    installTargets = "install install-man";
>  
> -  runtimePath = stdenv.lib.makeBinPath [getconf erlang socat];
> +  preBuild = ''
> +    export LANG=en_US.UTF-8 # fix elixir locale warning

Let’s use `C.UTF-8` here if possible.
