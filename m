From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Sat, 18 Feb 2017 15:56:19 +0000
Message-ID: <17106.rc101895771@nixpkgs.nixlore.dev>
In-Reply-To: <17106.r22640345@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.r22640345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r101895771
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +      advertisedAddresses = mkOption {
> +        default = [];
> +        description = "List of IP addresses this server is advertised under. See NetInfo(5)";
> +      };
> +      bosConfig = mkOption {
> +        type = types.package;
> +        default = bosConfig;

Have you verified that this renders well? You may need to use `defaultText`.
