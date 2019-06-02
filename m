From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flume module
Date: Sun, 02 Jun 2019 00:25:21 +0000
Message-ID: <60680.rc289622312@nixpkgs.nixlore.dev>
In-Reply-To: <60680.patch.5d8013c60764@nixpkgs.nixlore.dev>
References: <60680@nixpkgs.nixlore.dev> <60680.patch.5d8013c60764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60680#discussion_r289622312
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-flume.nix b/nixos/modules/services/misc/apache-flume.nix
> @@ -0,0 +1,138 @@
> [...]
> +        Flume environment config. This is sourced by flume on startup to
> +        set certain environment variables.
> +      '';
> +      default = ''
> +        export FLUME_JAVA_LIBRARY_PATH="${cfg.hadoopPackage}/lib/native"
> +        export FLUME_JAVA_OPTS="-Dlog4j.configuration=file:${logConfig}"
> +      '';
> +      defaultText = "";

Why empty?
