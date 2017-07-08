From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 08 Jul 2017 19:44:11 +0000
Message-ID: <21966.rc126288779@nixpkgs.nixlore.dev>
In-Reply-To: <21966.patch.962ad88f3e95@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.patch.962ad88f3e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126288779
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperd/default.nix b/pkgs/applications/virtualization/hyperd/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    #  "unvendorize" stuff.
> +    mv src/${goPackagePath}/vendor/github.com/hyperhq/* src/github.com/hyperhq/
> +    rmdir src/${goPackagePath}/vendor/github.com/hyperhq
> +    mv src/${goPackagePath}/vendor/github.com/* src/github.com/
> +    rmdir src/${goPackagePath}/vendor/github.com
> +    mv src/${goPackagePath}/vendor/* src/.
> +    cd src/${goPackagePath}

Please don't call cd outside a subshell.
