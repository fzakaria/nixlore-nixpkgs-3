From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 24 Oct 2019 13:32:54 +0000
Message-ID: <53416.rc338574791@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc338540545@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc338540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r338574791
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    substituteInPlace requirements/base.txt \
> +      --replace "django-cleanup==3.2.0" django-cleanup
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -R ./* $out
> +    unzip ${srcs.frontend} -d $out

This is a Django application and they usually do not provide any installer. While it would be nice if funkwhale would be usable without the NixOS module, given its a Django app it is typically managed using the `manage.py` script and various other executables are executed (gunicorn e.g.). Therefore, I think this approach is alright.

Note in another PR (https://github.com/NixOS/nixpkgs/pull/67951/files#diff-5e9f694ce07aa22a80eb0c049c03beaf) I recommended putting the contents of the Django application in a `site-packages` folder using `buildPythonPackage` because then the application could be added to the env (that would correspond to adding the `funkwhale` derivation to the Python env. That would be even nicer, especially if the Python env would be moved here!
