From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Tue, 01 Nov 2016 18:10:05 +0000
Message-ID: <19940.rc85988999@nixpkgs.nixlore.dev>
In-Reply-To: <19940.rc85794539@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev> <19940.rc85794539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#discussion_r85988999
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -57,24 +56,36 @@ let
> [...]
>    trivialBuilders = self: super:
> -    (import ../build-support/trivial-builders.nix {
> +    import ../build-support/trivial-builders.nix {
>        inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.xorg) lndir;
> -    });
> +    };
>  
> -  stdenvDefault = self: super: (import ./stdenv.nix topLevelArguments) {} pkgs;

Yeah, in my pull request (#18386), in `top-level/stdenv.nix`, if `crossSystem` is not null, then I make the final stdenv using the default stdenv like this:

```
 (mkPackages { bootStdenv = defaultStdenv; }).stdenvCross
```

So I think that's what @Ericson2314 means when he says there will be another level of bootstrapping.  So ultimately stdenv.nix does not need to use `pkgs`, but it will need `mkPackages`.
