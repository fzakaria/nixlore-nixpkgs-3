From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Tue, 17 Sep 2019 23:00:17 +0000
Message-ID: <68900.rc325421301@nixpkgs.nixlore.dev>
In-Reply-To: <68900.rc324695744@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev> <68900.rc324695744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#discussion_r325421301
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -183,7 +196,7 @@ rec {
>      '';
>  
>      preFixup = ''
> -      find $out -type f -exec remove-references-to -t ${go} -t ${stdenv.cc.cc} '{}' +
> +      find $out -type f -exec remove-references-to -t ${go.nativeDrv or go} -t ${stdenv.cc.cc} '{}' +

Especially for removing references, the `go` interpolated into that string must match the one used as a `nativeBuildInput`. So, `buildPackages.go` would have to replace each instance of `go` in that file. The drawback of this approach is that `go` becomes harder to override for this package.
