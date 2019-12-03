From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.progressbar2: Fix
Date: Tue, 03 Dec 2019 00:29:40 +0000
Message-ID: <74867.rc352931179@nixpkgs.nixlore.dev>
In-Reply-To: <74867.patch.ec1a44502815@nixpkgs.nixlore.dev>
References: <74867@nixpkgs.nixlore.dev> <74867.patch.ec1a44502815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74867#discussion_r352931179
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      rm -r tests/__pycache__
> -    rm tests/*.pyc
> +    find tests -name "*.pyc" | xargs -r rm
>    '';

these lines aren't needed anymore, can you just remove postPatch altogether?
