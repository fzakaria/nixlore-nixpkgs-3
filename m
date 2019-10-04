From: "Phlogistique" <Phlogistique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: add midi support
Date: Fri, 04 Oct 2019 12:47:26 +0000
Message-ID: <69199.rc331482532@nixpkgs.nixlore.dev>
In-Reply-To: <69199.patch.2a795789b6af@nixpkgs.nixlore.dev>
References: <69199@nixpkgs.nixlore.dev> <69199.patch.2a795789b6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69199#discussion_r331482532
X-GitHub-Login: Phlogistique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20447,7 +20447,9 @@ in
>  
>    wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };
>  
> -  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
> +  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi {
> +    ruby = ruby_2_4;

I think this pinning deserves a comment for context for the future reader who might want to update the dependency.
