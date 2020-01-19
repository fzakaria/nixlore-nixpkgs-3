From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: make all dependencies explicit
Date: Sun, 19 Jan 2020 22:23:46 +0000
Message-ID: <47728.rc368327817@nixpkgs.nixlore.dev>
In-Reply-To: <47728.rc362356330@nixpkgs.nixlore.dev>
References: <47728@nixpkgs.nixlore.dev> <47728.rc362356330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47728#discussion_r368327817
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

Ah, I didn’t see that it was just an insertion. You can use `i` or `a` for that instead of `s` iirc, but it doesn’t really matter.
