From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sat, 25 Apr 2020 19:59:03 +0000
Message-ID: <85993.rc415132872@nixpkgs.nixlore.dev>
In-Reply-To: <85993.rc415060710@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.rc415060710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415132872
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20288,7 +20288,7 @@ in
>  
>    kgraphviewer = libsForQt5.callPackage ../applications/graphics/kgraphviewer { };
>  
> -  khal = callPackage ../applications/misc/khal { };
> +  khal = python3.pkgs.callPackage ../applications/misc/khal { };

You are right. Considering this and your other comment, I concluded to take this 1 more step further. The next set of commits follow https://nixos.org/nixpkgs/manual/#python and use `toPythonModule` and use `callPackage` from `python-packages.nix`. I did this for all utilities we package made by `@pimutils`. This includes khard, khal, todoman and vdirsyncer.

As for your particular question, now you should be able to use `python38Packages.khal`. You can do this for all other utilities.
