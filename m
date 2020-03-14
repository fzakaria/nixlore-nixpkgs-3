From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octoprint: 1.3.12 -> 1.4.0, use python3
Date: Sat, 14 Mar 2020 10:59:33 +0000
Message-ID: <82392.rc392576470@nixpkgs.nixlore.dev>
In-Reply-To: <82392.patch.3188961af1fd@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev> <82392.patch.3188961af1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392#discussion_r392576470
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20887,7 +20887,7 @@ in
>  
>    octoprint = callPackage ../applications/misc/octoprint { };
>  
> -  octoprint-plugins = callPackage ../applications/misc/octoprint/plugins.nix { };
> +  octoprint-plugins = throw ''octoprint-plugins are now part of the octoprint package set.'';

```suggestion
  octoprint-plugins = throw ''octoprint-plugins are now part of the octoprint.python.pkgs package set.'';
```
