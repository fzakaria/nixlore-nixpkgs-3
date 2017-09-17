From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 13:35:10 +0000
Message-ID: <27340.rc139310650@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139310650
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -30,6 +46,39 @@ in
> [...]
> +          Enabling this will create a file <filename>/var/lib/glusterd/secure-access</filename>.
> +          Disabling will delete this file again.
> +        '';
> +        default = null;
> +        type = types.nullOr (types.submodule {
> +          options = {
> +            tlsKey = mkOption {
> +              default = null;

I think you need to remove this `default = null` and the other two below.

Either we want that the entire `tlsSettings` dict is `null`, or we want that it is not null, and in that case we want that the user provides all 3 of `tlsKey`, `tlsPem` and `caCert`, so those should not be nullable.
