From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Tue, 05 Dec 2017 23:44:29 +0000
Message-ID: <29396.rc155110331@nixpkgs.nixlore.dev>
In-Reply-To: <29396.rc154504899@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.rc154504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r155110331
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -82,7 +82,8 @@ stdenv.mkDerivation {
>  
>    inherit targetPrefix infixSalt;
>  
> -  outputs = [ "out" "man" ];
> +  outputs  = [ "out" "info" "man" ];
> +  outputsToInstall = [ "out" "info" "man" ];

What do you mean by `programs.man.enable`? I'll gladly just remove `outputsToInstall`, or do whatever you think is best, just confused what that is.
