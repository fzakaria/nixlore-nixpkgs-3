From: "neeasade" <neeasade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvc: init at unstable-2017-03-18
Date: Sun, 19 Mar 2017 16:31:06 +0000
Message-ID: <24037.rc106811383@nixpkgs.nixlore.dev>
In-Reply-To: <24037.rc106807992@nixpkgs.nixlore.dev>
References: <24037@nixpkgs.nixlore.dev> <24037.rc106807992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24037#discussion_r106811383
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
> @@ -10,23 +10,14 @@ stdenv.mkDerivation rec {
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  installFlags = [ "PREFIX=$(out)" ];
>  
>    postInstall = ''
> -    makeWrapper ${socat}/bin/socat $out/bin/socat \
> -      --prefix PATH : "$out/bin"
> -    wrapProgram $out/bin/mpvc
> +    wrapProgram $out/bin/mpvc --prefix PATH : "${socat}/bin/"

thanks
