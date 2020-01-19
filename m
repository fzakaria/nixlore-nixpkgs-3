From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: make all dependencies explicit
Date: Sun, 19 Jan 2020 09:11:37 +0000
Message-ID: <47728.rc368277791@nixpkgs.nixlore.dev>
In-Reply-To: <47728.rc362356330@nixpkgs.nixlore.dev>
References: <47728@nixpkgs.nixlore.dev> <47728.rc362356330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47728#discussion_r368277791
X-GitHub-Login: binarin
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

Intention here is to get proper PATH as early as possible. Line 1 is always shebang, so line 2 is the earliest place where PATH can be set. So in that case it shouldn't be brittle.
