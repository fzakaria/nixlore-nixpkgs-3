From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 05:55:29 +0000
Message-ID: <27508.rc128430396@nixpkgs.nixlore.dev>
In-Reply-To: <27508.rc128380773@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev> <27508.rc128380773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#discussion_r128430396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
> @@ -17,12 +17,15 @@ stdenv.mkDerivation rec {
> [...]
>      for i in $out/bin/{zkCli,zkCleanup}.sh; do
>        wrapProgram $i \
>          --set JAVA_HOME "${jre}" \
>          --prefix PATH : "${bash}/bin"
>      done
> +    substituteInPlace $out/bin/zkServer.sh \
> +        --replace /bin/echo ${coreutils}/bin/echo \
> +        --replace "/usr/bin/env bash" ${bash}/bin/bash

Try adding `bash` to `buildInputs`. This should do the trick.
