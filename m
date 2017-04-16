From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: fix preFixup failing
Date: Sun, 16 Apr 2017 07:38:49 +0000
Message-ID: <24942.rc111679872@nixpkgs.nixlore.dev>
In-Reply-To: <24942.patch.12f52d234e40@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev> <24942.patch.12f52d234e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942#discussion_r111679872
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -184,7 +184,7 @@ go.stdenv.mkDerivation (
>    '';
>  
>    preFixup = preFixup + ''
> -    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' +
> +    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' + || true

What was the error in this case?
