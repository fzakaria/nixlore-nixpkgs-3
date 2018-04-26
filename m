From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 16:41:41 +0000
Message-ID: <39464.rc184456688@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184420604@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184420604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184456688
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -53,7 +54,7 @@
>  
>  , passthru ? {}
>  
> -, doCheck ? false
> +, doCheck ? config.doCheckByDefault or false

This should have the same default as that for stdenv. The format-specific bits can change the default.
