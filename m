From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: define updateScript
Date: Thu, 23 May 2019 04:25:48 +0000
Message-ID: <61934.rc286771480@nixpkgs.nixlore.dev>
In-Reply-To: <61934.patch.6d81ca80ad9e@nixpkgs.nixlore.dev>
References: <61934@nixpkgs.nixlore.dev> <61934.patch.6d81ca80ad9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61934#discussion_r286771480
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/cocoapods/default.nix b/pkgs/development/mobile/cocoapods/default.nix
> @@ -9,6 +9,13 @@ bundlerApp rec {
>    gemset = if beta then ./gemset-beta.nix else ./gemset.nix;
>    exes = [ "pod" ];
>  
> +  passthru.updateScript = writeScript "update-cocoapods" ''
> +    #!${runtimeShell}

It's not obvious to me what the difference between `runtimeShell` and `stdenv.shell` is, though they appear to resolve to the same package on my system.
