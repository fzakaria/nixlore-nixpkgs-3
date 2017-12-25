From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update vdirsyncer
Date: Mon, 25 Dec 2017 14:52:02 +0000
Message-ID: <33052.rc158646852@nixpkgs.nixlore.dev>
In-Reply-To: <33052.patch.c94265c4edcf@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev> <33052.patch.c94265c4edcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052#discussion_r158646852
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
> @@ -1,16 +1,15 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://pypi.python.org/packages/04/12/358c2c7a27f06a71d69e44a4b7f62411524c25e6c7284b5a0f757a9ba068/milksnake-0.1.1.zip";
>      sha256 = "12bdyc2kjqpiq8wrbsk7ymcq2xdakri3bsvaqgsyzj33wyzbcwzy";
>    };
>  
> -  buildInputs = with python3Packages; [
> +  propagatedBuildInputs = [

Still, how is this going to work? If it uses cffi it tries to load a library, and for that it first needs to find it. How will it find that library outside build-time? And which library does it need?
