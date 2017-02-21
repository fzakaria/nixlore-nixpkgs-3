From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 21 Feb 2017 14:47:08 +0000
Message-ID: <17106.rc102223286@nixpkgs.nixlore.dev>
In-Reply-To: <17106.rc102099706@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.rc102099706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102223286
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ openafsPkgs ];
> +
> +    system.activationScripts.openafsServer = stringAfter
> +    [ (if config.services.openafsClient.enable then "openafs" else "etc") ] ''
> +      mkdir -p /etc/openafs/server
> +      cp -r ${afsConfig}/* /etc/openafs

What are you referring to? I don't use `preStart` up to now. And yes, it has to be copied. The server checks prior start if it is able to write its own configuration files. The openafs server inherently expects to be the owner of its configuration as it supports online reconfiguration that is reflected in those files. To make matters worse, the openafs server owns files in `/etc/openafs` **and** `/etc/openafs/server` while the client wants to read its own files from `/etc/openafs`. So, both services must be able to copy/link files to those directories independently from each other, which is not easily achievable with the normal `environment.etc` approach. Neither the client nor the server can be redirected to use other configuration locations during runtime. (It could be set during build time but not independently for the server and the client.)
