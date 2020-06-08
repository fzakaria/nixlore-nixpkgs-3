From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Mon, 08 Jun 2020 14:19:16 +0000
Message-ID: <68900.rc436745733@nixpkgs.nixlore.dev>
In-Reply-To: <68900.rc324695744@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev> <68900.rc324695744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#discussion_r436745733
X-GitHub-Login: Ericson2314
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

Yes that is a the drawback, but splicing is evil in using things like `builtins.tryEval` and still falling over itself when the packages are too different. It's better to use `buildInputs.go`, I'm afraid. If you really want, you could do `goForBuild = buildPackages.go` in the override list or something and use that.
