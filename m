From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Sat, 14 Oct 2017 21:09:30 +0000
Message-ID: <30419.rc144703686@nixpkgs.nixlore.dev>
In-Reply-To: <30419.patch.a322afcb90f2@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.patch.a322afcb90f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r144703686
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
> @@ -11,6 +11,9 @@ let
>           else if stdenv.is64bit
>                then"x64"
>                else "ia32";
> +
> +  librarySuffix = if stdenv.isDarwin then "dylib" else "so";

@Ericson2314 was kind enough to put this knowledge into the stdenv for us! Try `stdenv.hostPlatform.extensions.sharedLibrary`. Note that that one gives you the period as well.
