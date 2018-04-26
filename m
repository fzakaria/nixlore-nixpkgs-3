From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 15:42:20 +0000
Message-ID: <39464.rc184437096@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184420604@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184420604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184437096
X-GitHub-Login: oxij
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

I will set this to `true` in a separate PR. The builder still needs `doCheck` though, because python's `doCheck` is stdenv's `doInstallCheck`.
