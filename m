From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Tue, 26 Sep 2017 20:19:35 +0000
Message-ID: <29628.rc141171857@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.0c76230b2716@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.0c76230b2716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r141171857
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/linuxkit-builder/kernel.nix b/pkgs/build-support/vm/linuxkit-builder/kernel.nix
> @@ -0,0 +1,10 @@
> +{ pkgs }:
> +
> +(pkgs.linuxPackages_custom {
> +  inherit (pkgs.linux_4_9) src;
> +  version = "${pkgs.linux_4_9.version}-linuxkit";
> +  configfile = pkgs.fetchurl {
> +    url = https://raw.githubusercontent.com/linuxkit/linuxkit/cb1c74977297b326638daeb824983f0a2e13fdf2/kernel/kernel_config-4.9.x-x86_64;

Maybe a comment about how you picked this version and what someone might want to do to update it?
