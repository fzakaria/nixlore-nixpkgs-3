From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 20:19:45 +0000
Message-ID: <24139.rc107264142@nixpkgs.nixlore.dev>
In-Reply-To: <24139.rc107064983@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.rc107064983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107264142
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -15,7 +17,8 @@
>    cups ? null, mysql ? null, postgresql ? null,
>  
>    # options
> -  mesaSupported, mesa,
> +  mesaSupported ? (!stdenv.isDarwin),

Thx for the insights @vcunat . I still propose to re-enable mesa/libGL support in a separate PR for the series of currently maintained qt-5 release. What do you think?
