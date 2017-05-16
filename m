From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Tue, 16 May 2017 06:44:07 +0000
Message-ID: <22789.rc116665316@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r116665316
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    substitute ${pathsPy} ipaplatform/nixos/paths.py \
> +      --subst-var out \
> +      --subst-var-by bind ${bind.dnsutils} \
> +      --subst-var-by curl ${curl} \
> +      --subst-var-by kerberos ${kerberos}
> +  '';
> +
> +  PYTHON="${python2}/bin/python";

${python.interpreter}
