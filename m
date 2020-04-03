From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-full: init SQL and CSV support
Date: Fri, 03 Apr 2020 07:26:18 +0000
Message-ID: <77619.rc402785490@nixpkgs.nixlore.dev>
In-Reply-To: <77619.patch.52f46fe1e16e@nixpkgs.nixlore.dev>
References: <77619@nixpkgs.nixlore.dev> <77619.patch.52f46fe1e16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77619#discussion_r402785490
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -12,10 +14,12 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ perl procps ];
> +  propagatedbuildInputs = extraPerlPackages;

Spelled wrong and I don't think it is needs to be propagated since parallel is not a library but an application.
