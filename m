From: "stefanwouldgo" <stefanwouldgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Tue, 04 Oct 2016 16:20:19 +0000
Message-ID: <19073.rc81795893@nixpkgs.nixlore.dev>
In-Reply-To: <19073.rc81608354@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.rc81608354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81795893
X-GitHub-Login: stefanwouldgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    buildPhase = let
> +      sbtBootDir = "./.sbt/boot/";
> +      sbtIvyHome = "/var/tmp/`whoami`/.ivy";
> +      sbtOpts = "-XX:PermSize=190m -Dsbt.boot.directory=${sbtBootDir} -Dsbt.ivy.home=${sbtIvyHome}";
> +      in ''
> +        mkdir -p ${sbtBootDir}
> +        mkdir -p ${sbtIvyHome}

Interesting, where exactly? And on what kind of system? Maybe we cannot assume a writable /var/tmp?
