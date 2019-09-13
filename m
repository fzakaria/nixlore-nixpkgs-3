From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.dyndnsc: init at 0.5.1
Date: Fri, 13 Sep 2019 21:49:55 +0000
Message-ID: <68663.rc324379825@nixpkgs.nixlore.dev>
In-Reply-To: <68663.rc324315719@nixpkgs.nixlore.dev>
References: <68663@nixpkgs.nixlore.dev> <68663.rc324315719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68663#discussion_r324379825
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2759,6 +2759,8 @@ in
>  
>    dvtm-unstable = callPackage ../tools/misc/dvtm/unstable.nix {};
>  
> +  dyndnsc = python3Packages.dyndnsc;

Since it should only be used as an application, I moved it to `pkgs/applications/networking/dyndns/dyndnsc` and removed it from `python-packages.nix`.
