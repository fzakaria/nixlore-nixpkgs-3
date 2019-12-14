From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ameba: 0.10.1 -> 0.11.0
Date: Sat, 14 Dec 2019 13:22:03 +0000
Message-ID: <75542.rc357917529@nixpkgs.nixlore.dev>
In-Reply-To: <75542.patch.90f84bc5dd89@nixpkgs.nixlore.dev>
References: <75542@nixpkgs.nixlore.dev> <75542.patch.90f84bc5dd89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75542#discussion_r357917529
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ameba/default.nix b/pkgs/development/tools/ameba/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.11.0";
>  
>    src = fetchFromGitHub {
>      owner  = "crystal-ameba";
>      repo   = "ameba";
> -    rev    = "v0.10.1";
> -    sha256 = "0dcw7px7g0c5pxpdlirhirqzhcc7gdwdfiwb9kgm4x1k74ghjgxq";
> +    rev    = "v0.11.0";

would you mind adding `rec` to `stdenv.mkDerivation`, and use version here?
```suggestion
    rev    = "v${version}";
```
