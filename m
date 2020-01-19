From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: make all dependencies explicit
Date: Sun, 19 Jan 2020 11:43:24 +0000
Message-ID: <47728.rc368287473@nixpkgs.nixlore.dev>
In-Reply-To: <47728.rc362356375@nixpkgs.nixlore.dev>
References: <47728@nixpkgs.nixlore.dev> <47728.rc362356375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47728#discussion_r368287473
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
> @@ -14,23 +15,39 @@ stdenv.mkDerivation rec {
> [...]
> -    # so we patch that into the env-script
> -    substituteInPlace $out/sbin/rabbitmq-env \
> -      --replace 'RABBITMQ_SCRIPTS_DIR=`dirname $SCRIPT_PATH`' \
> -                "RABBITMQ_SCRIPTS_DIR=$out/sbin"
> +    # We know exactly where rabbitmq is gonna be, so we patch that into the env-script.
> +    # By doing it early we make sure that auto-detection for this will
> +    # never be executed (somewhere below in the script).
> +    sed -i $out/sbin/rabbitmq-env -e "2s|^|RABBITMQ_SCRIPTS_DIR=$out/sbin\n|"

The same (it just interacts with the rest of the script a bit differently, but still quite reliably)
