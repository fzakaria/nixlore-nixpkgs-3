From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Sun, 17 May 2020 08:17:00 +0000
Message-ID: <87865.rc426232102@nixpkgs.nixlore.dev>
In-Reply-To: <87865.rc425936988@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev> <87865.rc425936988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865#discussion_r426232102
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1607,6 +1607,13 @@ in {
> [...]
>    vdf = callPackage ../development/python-modules/vdf { };
>  
> +  vdirsyncer = disabledIf (!isPy3k) (callPackage ../development/python-modules/vdirsyncer {
> +    inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Security;
> +    inherit (pkgs) pkg-config openssl rustPlatform;
> +  });
> +
> +  vdirsyncerStable = disabledIf (!isPy3k) (callPackage ../development/python-modules/vdirsyncer/stable.nix { });

:trumpet:
