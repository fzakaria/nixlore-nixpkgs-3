From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dolphinEmuMaster: Enable Darwin building
Date: Mon, 13 Nov 2017 21:06:51 +0000
Message-ID: <31546.rc150664771@nixpkgs.nixlore.dev>
In-Reply-To: <31546.rc150620275@nixpkgs.nixlore.dev>
References: <31546@nixpkgs.nixlore.dev> <31546.rc150620275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31546#discussion_r150664771
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
> @@ -0,0 +1,15 @@
> +{ stdenv, fetchFromGitHub
> +, common
> +}:
> +
> +common.overrideDerivation (super : rec {

Yeah... on second thought the override should be in top-level like this:
```
wxGTK31 = wxGTK30.overrideDerivation (super : rec {
...
)};
```
Or are you saying override should be avoided entirely? It seems to be used a handful of times in top-level.
