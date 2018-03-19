From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: mark as broken under Python 3
Date: Mon, 19 Mar 2018 09:12:27 +0000
Message-ID: <37363.rc175366595@nixpkgs.nixlore.dev>
In-Reply-To: <37363.rc175358893@nixpkgs.nixlore.dev>
References: <37363@nixpkgs.nixlore.dev> <37363.rc175358893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37363#discussion_r175366595
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor/default.nix b/pkgs/development/python-modules/thumbor/default.nix
> @@ -46,6 +46,7 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    meta = with stdenv.lib; {
> +    broken = isPy3k; # see https://github.com/thumbor/thumbor/issues/1004

Sure, updated.
