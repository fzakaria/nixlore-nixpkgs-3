From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Fri, 05 Apr 2019 14:51:51 +0000
Message-ID: <59010.rc272623133@nixpkgs.nixlore.dev>
In-Reply-To: <59010.rc272551036@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.rc272551036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272623133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncerStable/default.nix b/pkgs/tools/misc/vdirsyncerStable/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    sed -i 's/spec.add_external_build(cmd=cmd/spec.add_external_build(cmd="true"/g' setup.py
> +  '';
> +
> +  LC_ALL = "en_US.utf8";
> +
> +  checkPhase = ''
> +    rm -rf vdirsyncer
> +    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH

Why did you just remove the entire `checkPhase`? Please keep the third line.
