From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Wed, 25 Jul 2018 11:13:51 +0000
Message-ID: <44083.rc205069657@nixpkgs.nixlore.dev>
In-Reply-To: <44083.rc205054645@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.rc205054645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205069657
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libossp-uuid/default.nix b/pkgs/development/libraries/libossp-uuid/default.nix
> @@ -12,6 +12,12 @@ stdenv.mkDerivation {
>  
>    configureFlags = stdenv.lib.optional stdenv.isFreeBSD "--with-pic";
>  
> +  patches = [ ./shtool.patch ];
> +
> +  preConfigure = ''
> +  export ac_cv_va_copy=yes

Thats the problem. This `configure` script does not allow you to fix the test results on `va_copy`. Please advise a better approach, if any.
