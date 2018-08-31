From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.8 -> 1.12
Date: Fri, 31 Aug 2018 19:27:38 +0000
Message-ID: <45877.rc214453915@nixpkgs.nixlore.dev>
In-Reply-To: <45877.patch.a4f7bcfac3f8@nixpkgs.nixlore.dev>
References: <45877@nixpkgs.nixlore.dev> <45877.patch.a4f7bcfac3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45877#discussion_r214453915
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "1.12";
>  
>    src = fetchFromGitHub {
>      owner = "qt-labs";
>      repo = "qbs";
> -    rev = "fa9c21d6908e0dad805113f570ac883c1dc5067a";
> -    sha256 = "1manriz75rav1vldkk829yk1la9md4m872l5ykl9m982i9801d9g";
> +    rev = "2440b19b288096e1601674de2ac15c560af469cd";

The qbs releases are tagged so this should be `rev = "v${version}"` for easier updating. I don't know why that wasn't the case before.
