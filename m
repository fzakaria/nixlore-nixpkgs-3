From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: switch to build from source & mostly fix on Darwin
Date: Sun, 12 Mar 2017 02:36:40 +0000
Message-ID: <23776.rc105547302@nixpkgs.nixlore.dev>
In-Reply-To: <23776.rc105546631@nixpkgs.nixlore.dev>
References: <23776@nixpkgs.nixlore.dev> <23776.rc105546631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23776#discussion_r105547302
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -1,47 +1,54 @@
> [...]
> -      --prefix PATH : ${binPath}
> +  # TODO: turn these completions on (this code seemed to fail)
> +  postInstall = ''
> +    # mkdir -p $bin/share/bash-completion/completions/
> +    # HOME=$PWD $bin/bin/minikube completion bash > $bin/share/bash-completion/completions/minikube
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -delete_rpath $out/lib $bin/bin/localkube
>    '';

That seems like a more general `buildGoPackage` thing, right? Also, the `bin` output doesn't have the source.
