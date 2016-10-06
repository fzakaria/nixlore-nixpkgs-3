From: "stefanwouldgo" <stefanwouldgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Thu, 06 Oct 2016 05:29:50 +0000
Message-ID: <19073.rc82119308@nixpkgs.nixlore.dev>
In-Reply-To: <19073.rc81608354@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.rc81608354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r82119308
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

is this maybe a duplicate of this bug: https://github.com/NixOS/nix/issues/759 ?
