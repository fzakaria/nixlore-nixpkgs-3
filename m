From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Fri, 02 Feb 2018 08:55:46 +0000
Message-ID: <34493.rc165587941@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#discussion_r165587941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/udocker/default.nix b/pkgs/applications/virtualization/udocker/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  buildInputs = [ proot patchelf fakechroot runc simplejson pycurl coreutils ];
> +
> +  postPatch = ''
> +      substituteInPlace udocker.py --replace /usr/sbin:/sbin:/usr/bin:/bin $PATH
> +      substituteInPlace udocker.py --replace /bin/chmod ${coreutils}/bin/chmod
> +      substituteInPlace udocker.py --replace /bin/rm ${coreutils}/bin/chmod

You probably don't want to replace `rm` by `chmod`.
