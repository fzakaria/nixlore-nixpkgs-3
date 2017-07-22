From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sat, 22 Jul 2017 18:06:27 +0000
Message-ID: <27340.rc128901973@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r128901973
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -30,6 +46,30 @@ in
> [...]
> +      tlsPem = mkOption {
> +        default = null;
> +        type = types.nullOr types.path;
> +        description = "GlusterFS path of TLS certificate.";
> +      };
> +
> +      caCert = mkOption {
> +        default = null;

There should be some `assert`s here that ensure that when `enableTLS` is true, `tlsKey` and `tlsKey` and `tlsPem` are not null.

Better yet, make a `tlsSettings` option of type `submodule` that can be either `null` (for TLS being disabled), or a `{}` with the 3 options inside, each non-nullable.

An example of how to do that can be found here:

https://github.com/nh2/nixops-gluster-example/blob/8a859f0a702efd38bef9a202e1b031f1db6a44d3/modules/nh2-glusterfs-server.nix#L128-L160
