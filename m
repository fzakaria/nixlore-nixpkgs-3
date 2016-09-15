From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: mps-youtube 0.2.6 -> 0.2.7.1
Date: Thu, 15 Sep 2016 19:40:04 +0000
Message-ID: <18636.rc79045080@nixpkgs.nixlore.dev>
In-Reply-To: <18636.patch.2e38e49b3481@nixpkgs.nixlore.dev>
References: <18636@nixpkgs.nixlore.dev> <18636.patch.2e38e49b3481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18636#discussion_r79045080
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -28490,15 +28490,16 @@ in modules // {
>  
>    mps-youtube = buildPythonPackage rec {
>      name = "mps-youtube-${version}";
> -    version = "0.2.6";
> +    version = "0.2.7.1";
>  
>      disabled = (!isPy3k);
> +    doCheck = false;

Could you add a comment stating why the tests are disabled?
