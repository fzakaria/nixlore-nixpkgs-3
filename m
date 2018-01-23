From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] misc minor cross fixups from @bgamari
Date: Tue, 23 Jan 2018 08:53:13 +0000
Message-ID: <34173.rc163176604@nixpkgs.nixlore.dev>
In-Reply-To: <34173.patch.8f8b836bce23@nixpkgs.nixlore.dev>
References: <34173@nixpkgs.nixlore.dev> <34173.patch.8f8b836bce23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34173#discussion_r163176604
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" ];
>  
> -  nativeBuildInputs = [ perl help2man ];
> +  nativeBuildInputs = [ perl help2man m4 ];

Is it really both `nativeBuildInput` and `propagatedBuildInput`?
