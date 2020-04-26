From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sun, 26 Apr 2020 08:12:28 +0000
Message-ID: <85993.rc415249816@nixpkgs.nixlore.dev>
In-Reply-To: <85993.rc415133786@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.rc415133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415249816
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -859,6 +859,23 @@ in {
>  
>    kconfiglib = callPackage ../development/python-modules/kconfiglib { };
>  
> +  todoman = disabledIf (!isPy3k) callPackage ../applications/office/todoman {

OK. In the latest changes I used `toPythonPacakge` only for `vdirsyncer` which is imported as a python module in `khal`'s tests. @veprbl what's all packages by `@pimutils` considered an application, are override-able with `python3 = python38;` and specifically vdirsyncer with `python38` can be used via: `python38.pkgs.vdirsyncer`.
