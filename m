From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chase: init at 0.5.2
Date: Mon, 02 Jan 2017 19:01:58 +0000
Message-ID: <21590.rc94339929@nixpkgs.nixlore.dev>
In-Reply-To: <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev> <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590#discussion_r94339929
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4359,6 +4359,10 @@ in
>  
>    which = callPackage ../tools/system/which { };
>  
> +  chase = callPackage ../tools/system/chase {
> +    inherit boehmgc;

`callPackage` is supposed to fill in all missing parameter from the enclosing scope; this explicit `inherit` ought to be unnecessary here.
