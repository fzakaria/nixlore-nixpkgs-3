From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: cross compile runtime for ARM
Date: Sun, 17 Mar 2019 18:06:00 +0000
Message-ID: <57816.rc266251475@nixpkgs.nixlore.dev>
In-Reply-To: <57816.patch.e3532d197505@nixpkgs.nixlore.dev>
References: <57816@nixpkgs.nixlore.dev> <57816.patch.e3532d197505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57816#discussion_r266251475
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -94,7 +112,7 @@ in
>      postInstall = ''
>        PATH=$out/bin:$PATH patchShebangs $out
>  
> -      ${optionalString enableNpm ''
> +      ${optionalString (enableNpm && stdenv.hostPlatform == stdenv.buildPlatform) ''

maybe the build-time npm can be used to create bash completions for cross compiling
