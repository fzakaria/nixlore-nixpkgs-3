From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: check tzinfo version
Date: Thu, 06 Apr 2017 21:39:47 +0000
Message-ID: <24682.rc110274107@nixpkgs.nixlore.dev>
In-Reply-To: <24682.patch.515a3ab45097@nixpkgs.nixlore.dev>
References: <24682@nixpkgs.nixlore.dev> <24682.patch.515a3ab45097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24682#discussion_r110274107
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -211,13 +211,13 @@ in
>      buildInputs = [ curl ];
>    };
>  
> -  tzinfo = attrs: {
> +  tzinfo = attrs: if lib.versionAtLeast attrs.version "1.0" then {

You can use `stdenv.lib.optionalAttrs` instead of the if statement.
