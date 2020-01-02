From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: make all dependencies explicit
Date: Thu, 02 Jan 2020 01:48:39 +0000
Message-ID: <47728.rc362356330@nixpkgs.nixlore.dev>
In-Reply-To: <47728.patch.731fd975be63@nixpkgs.nixlore.dev>
References: <47728@nixpkgs.nixlore.dev> <47728.patch.731fd975be63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47728#discussion_r362356330
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
> @@ -14,23 +15,39 @@ stdenv.mkDerivation rec {
> [...]
> +    getconf # for getting memory limits
> +    socat systemd procps # for systemd unit activation check
> +    gnused coreutils # used by helper scripts
> +  ];
>    postInstall = ''
> -    echo 'PATH=${runtimePath}:''${PATH:+:}$PATH' >> $out/sbin/rabbitmq-env
> +    # rabbitmq-env calls to sed/coreutils, so provide everything early
> +    sed -i $out/sbin/rabbitmq-env -e '2s|^|PATH=${runtimePath}\''${PATH:+:}\$PATH/\n|'

Is `2s` a line filter? They are usually quite brittle in my experience.
