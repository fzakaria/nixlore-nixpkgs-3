From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Fri, 18 Oct 2019 16:05:09 +0000
Message-ID: <71286.rc336565110@nixpkgs.nixlore.dev>
In-Reply-To: <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r336565110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -995,6 +995,8 @@ in {
>  
>    pylev = callPackage ../development/python-modules/pylev { };
>  
> +  pylibftdi = callPackage ../development/python-modules/pylibftdi { };

use this area to pass the individual packages, instead of the entire pkgs namespace, makes it easier to override
```suggestion
  pylibftdi = callPackage ../development/python-modules/pylibftdi { 
    inherit (pkgs) libusb1;
  };
```
