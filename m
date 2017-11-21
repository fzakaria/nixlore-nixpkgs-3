From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 12:26:56 +0000
Message-ID: <30882.rc152259716@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r152259716
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "lib" "man" "dev" ];
>  
>    nativeBuildInputs =
> -    [ pkgconfig intltool gperf libxslt
> +    [ pkgconfig intltool buildPackages.gperf libxslt
>        /* FIXME: we may be able to prevent the following dependencies

How can this be needed?
