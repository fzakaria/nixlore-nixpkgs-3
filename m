From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Sat, 18 Feb 2017 15:55:00 +0000
Message-ID: <17106.rc101895727@nixpkgs.nixlore.dev>
In-Reply-To: <17106.r22640345@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.r22640345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r101895727
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +      enable = mkOption {
> +        default = false;
> +        description = "Whether to enable the OpenAFS server.";
> +      };
> +
> +      adminUsers = mkOption {
> +        type = types.listOf types.string;

Please use `types.str` unless you actually want the merge semantics of `string`.
