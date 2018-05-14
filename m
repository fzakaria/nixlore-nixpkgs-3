From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: fix setup and nixos test
Date: Mon, 14 May 2018 22:59:01 +0000
Message-ID: <40522.rc188123237@nixpkgs.nixlore.dev>
In-Reply-To: <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
References: <40522@nixpkgs.nixlore.dev> <40522.patch.c769f9b866a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40522#discussion_r188123237
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -42,6 +42,30 @@ in
> [...]
> +          -Dkaraf.etc=${pkgs.nexus}/etc/karaf
> +          -Djava.util.logging.config.file=${pkgs.nexus}/etc/karaf/java.util.logging.properties
> +          -Dkaraf.data=${cfg.home}/nexus3
> +          -Djava.io.tmpdir=${cfg.home}/nexus3/tmp
> +          -Dkaraf.startLocalConsole=false
> +        '';
> +
> +        description = "Options for the JVM written to `nexus.jvmopts`";

Can you add a link to where the nexus-specific jvm options are explained in the nexus docs ?
