From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: init at 77.0.3865.105
Date: Thu, 16 May 2019 01:47:53 +0000
Message-ID: <52352.rc284512911@nixpkgs.nixlore.dev>
In-Reply-To: <52352.rc284422519@nixpkgs.nixlore.dev>
References: <52352@nixpkgs.nixlore.dev> <52352.rc284422519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52352#discussion_r284512911
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    else throw "no seccomp policy files available for host platform";
> +
> +  # used to turn symlinks into real files because write permissions are necessary for the vendoring process
> +  delink = src: runCommand src.name {
> +    preferLocalBuild = true;
> +    allowSubstitutes = false;
> +  } ''
> +    cp -prL --reflink=auto ${src} $out

From nonofficial information I could find online that is not the case, and the default unpackPhase for directories uses `--reflink=auto` as well.
