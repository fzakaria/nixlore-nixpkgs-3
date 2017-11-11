From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Sat, 11 Nov 2017 15:51:08 +0000
Message-ID: <22789.rc150386504@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r150386504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nss/default.nix b/pkgs/development/python-modules/nss/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +        --replace /usr/bin/modutil ${nss.tools}/bin/modutil \
> +        --replace /usr/bin/pk12util ${nss.tools}/bin/pk12util
> +    done
> +  '';
> +
> +  checkPhase = ''
> +    export PYTHONPATH=$(echo $(pwd)/build/lib.*):$PYTHONPATH
> +    python test/run_tests

`${python}`
