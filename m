From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:18:13 +0000
Message-ID: <26924.rc124553290@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124553290
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
> -    type="Application";
> -    startupNotify = "false";
> -    categories = "Development;";
> -    mimeType = "application/x-pharo-image";
> -  };
> +  # Choose target platform name in the format used by the vm.
> +  flavor =
> +    if      stdenv.isLinux && stdenv.isi686    then "linux32x86"

This can be factored, but perhaps it was a conscious choice. No need to reply, just consider it.
