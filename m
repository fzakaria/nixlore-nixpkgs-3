From: "joelthompson" <joelthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Wed, 19 Jul 2017 22:17:50 +0000
Message-ID: <27508.rc128382501@nixpkgs.nixlore.dev>
In-Reply-To: <27508.rc128380773@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev> <27508.rc128380773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#discussion_r128382501
X-GitHub-Login: joelthompson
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

Yes, I'm replacing the shebang, and no, it's not getting automatically replaced. I removed the replace here and reran the build:

```
$ nixos-rebuild --show-trace -I nixos=/root/nixpkgs/nixos/ -I nixpkgs=/root/nixpkgs/ build
...
building path(s) ‘/nix/store/3s4n8pq7jq2cjpzxi8304yw3hjvfbfas-zookeeper-3.4.9’
...
$ head -n 1 /nix/store/3s4n8pq7jq2cjpzxi8304yw3hjvfbfas-zookeeper-3.4.9/bin/zkServer.sh 
#!/usr/bin/env bash
```

Don't know why that is, haven't looked deeply into the zookeeper package, just wanted to minimally modify it to support exhibitor (which requires zkServer.sh).
