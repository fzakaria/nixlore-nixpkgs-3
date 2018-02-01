From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Thu, 01 Feb 2018 12:55:40 +0000
Message-ID: <34493.rc165347474@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#discussion_r165347474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/udocker/default.nix b/pkgs/applications/virtualization/udocker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ proot python patchelf fakechroot runc pythonPackages.simplejson pythonPackages.pycurl coreutils ];
> +
> +  buildPhase = ''
> +      substituteInPlace udocker.py --replace /usr/sbin:/sbin:/usr/bin:/bin $PATH
> +      substituteInPlace udocker.py --replace /bin/chmod ${coreutils}/bin/chmod
> +      substituteInPlace udocker.py --replace /bin/rm ${coreutils}/bin/chmod
> +      substituteInPlace udocker.py --replace "autoinstall = True" "autoinstall = False"

This belongs into `postPatch`.
