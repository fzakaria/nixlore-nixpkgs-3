From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 16:52:08 +0000
Message-ID: <27340.rc139315431@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139315431
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -59,9 +59,9 @@ in
>          default = null;
>          type = types.nullOr (types.submodule {
>            options = {
> -            tlsKey = mkOption {
> +            tlsKeyPath = mkOption {
>                default = null;
> -              type = types.path;
> +              type = types.str;

This does not protect against accidentally copying things into the store. It still accepts path literals, as in `/my/secret.key` which will be copied on eval.
