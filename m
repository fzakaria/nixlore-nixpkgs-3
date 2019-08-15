From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Thu, 15 Aug 2019 12:31:33 +0000
Message-ID: <64607.rc314286661@nixpkgs.nixlore.dev>
In-Reply-To: <64607.rc314091350@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.rc314091350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r314286661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -1,38 +1,72 @@
> [...]
>      "--enable-contrast"
> +    "--enable-dst-correction"
> +    "--enable-extras"
>    ] ++ stdenv.lib.optional withGimpPlugin "--with-gimp";
>  
> -  postInstall = stdenv.lib.optionalString withGimpPlugin ''
> +  postInstall = ''
> +    rm -f $out/bin/dcraw

I merely copied the flags from https://github.com/NixOS/nixpkgs/commit/63a234c4a720f3457801043276e1884e451d3b85#diff-9120f8657759d45707b61eaf16c44e4bL188-L196. The [original packager](https://github.com/NixOS/nixpkgs/commit/b241732d8cd5c6b22bfd8f2a256d33790929f5c5) must have added it for the sake of completeness, but since the binaries would not be available when used as a GIMP plug-in anyway, there should be no reason to include extras for a plug-in. Could you drop it and mention the reasons in the commit message?
