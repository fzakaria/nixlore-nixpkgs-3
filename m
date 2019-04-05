From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Fri, 05 Apr 2019 11:45:06 +0000
Message-ID: <59010.rc272551569@nixpkgs.nixlore.dev>
In-Reply-To: <59010.r223227656@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.r223227656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272551569
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncerStable/default.nix b/pkgs/tools/misc/vdirsyncerStable/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      --replace "perform_health_check=False" ""
> +    substituteInPlace tests/unit/test_repair.py \
> +      --replace $'@settings(perform_health_check=False)  # Using the random module for UIDs\n' ""
> +
> +    # for setuptools_scm:
> +    echo 'Version: ${version}' >PKG-INFO
> +
> +    sed -i 's/spec.add_external_build(cmd=cmd/spec.add_external_build(cmd="true"/g' setup.py

Please check whether these are still necessary.
