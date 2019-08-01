From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] selinux: 2.7 -> 2.8
Date: Thu, 01 Aug 2019 17:31:01 +0000
Message-ID: <56965.rc309813307@nixpkgs.nixlore.dev>
In-Reply-To: <56965.rc303225481@nixpkgs.nixlore.dev>
References: <56965@nixpkgs.nixlore.dev> <56965.rc303225481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56965#discussion_r309813307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
> @@ -6,24 +6,22 @@ with stdenv.lib;
> [...]
>  
>    nativeBuildInputs = [ bison flex pkgconfig ];
>    buildInputs = [ libsepol libselinux bzip2 audit ]
>      ++ optionals enablePython [ swig python ];
>  
>    preBuild = ''
> -    makeFlagsArray+=("PREFIX=$out")
> +    makeFlagsArray+=("PREFIX=/")

Yup, I already did that in `libselinux`: https://github.com/NixOS/nixpkgs/commit/af9f765b1f5f4243a0b1b247e66de4849705225c#diff-025612052707a295d6f7424b3dba06bc It should be done here as well.
