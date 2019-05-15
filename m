From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: init at 77.0.3865.105
Date: Wed, 15 May 2019 19:49:02 +0000
Message-ID: <52352.rc284422519@nixpkgs.nixlore.dev>
In-Reply-To: <52352.patch.d3b0f178ef74@nixpkgs.nixlore.dev>
References: <52352@nixpkgs.nixlore.dev> <52352.patch.d3b0f178ef74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52352#discussion_r284422519
X-GitHub-Login: JohnAZoidberg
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

Is `--reflink=auto` not the default? The manpage doesn't seem to say.
