From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Thu, 06 Dec 2018 17:47:26 +0000
Message-ID: <51627.rc239549347@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r239549347
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    preFixup = ''
> +      find $out -type f -exec remove-references-to -t ${go} -t ${stdenv.cc.cc} '{}' +
> +      find $out -type f -exec remove-references-to -t ${stdenv.glibc.dev} '{}' +
> +    '';
> +
> +  meta = {
> +    homepage = https://podman.io/;
> +    description = "libpod is a library used to create container pods.";

No dot at the end of the descritpion.
Maybe `A program for managing pods, containers, and container images` would be more better.
