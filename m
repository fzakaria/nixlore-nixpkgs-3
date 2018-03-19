From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: mark as broken under Python 3
Date: Mon, 19 Mar 2018 08:36:09 +0000
Message-ID: <37363.rc175358893@nixpkgs.nixlore.dev>
In-Reply-To: <37363.patch.d8c26c0db7a5@nixpkgs.nixlore.dev>
References: <37363@nixpkgs.nixlore.dev> <37363.patch.d8c26c0db7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37363#discussion_r175358893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor/default.nix b/pkgs/development/python-modules/thumbor/default.nix
> @@ -46,6 +46,7 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    meta = with stdenv.lib; {
> +    broken = isPy3k; # see https://github.com/thumbor/thumbor/issues/1004

shouldn’t we use the disabled property? This gives an error message which is way more helpful
