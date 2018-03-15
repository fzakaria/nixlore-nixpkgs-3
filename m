From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 15 Mar 2018 18:10:44 +0000
Message-ID: <37012.rc174880385@nixpkgs.nixlore.dev>
In-Reply-To: <37012.patch.9c6b76f6af9f@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.patch.9c6b76f6af9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r174880385
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -14,6 +14,8 @@ appleDerivation {
>        -Wl,-reexport_library -Wl,$out/lib/libcharset.dylib
>    '';
>  
> +  setup-hook = ../../../../development/libraries/libiconv/setup-hook.sh;

I wonder if anyone has a better solution to this ugliness? Ideally, I want to avoid having two setup hooks.
