From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 08 Jul 2017 19:45:26 +0000
Message-ID: <21966.rc126288794@nixpkgs.nixlore.dev>
In-Reply-To: <21966.patch.962ad88f3e95@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.patch.962ad88f3e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126288794
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperd/default.nix b/pkgs/applications/virtualization/hyperd/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  buildPhase = ''
> +    echo "Go path = $GOPATH"
> +    make
> +  '';
> +
> +  preFixup = ''
> +    # remove references to go compiler, gcc and glibc

I guess we have a remove-references feature for this (should be easy to find). If it is not applicable, please elaborate in the code.
