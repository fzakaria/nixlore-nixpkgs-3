From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Fri, 15 May 2020 17:10:14 +0000
Message-ID: <87865.rc425936988@nixpkgs.nixlore.dev>
In-Reply-To: <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev> <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865#discussion_r425936988
X-GitHub-Login: jonringer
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

please move disable logic inside the expression
```suggestion
  vdirsyncer = callPackage ../development/python-modules/vdirsyncer {
    inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Security;
    inherit (pkgs) pkg-config openssl rustPlatform;
  };

  vdirsyncerStable = callPackage ../development/python-modules/vdirsyncer/stable.nix { };
```
