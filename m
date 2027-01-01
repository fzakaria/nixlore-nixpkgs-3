From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maki: init at 0.8.3
Date: Fri, 01 Jan 2027 13:51:56 +0000
Message-ID: <608661.rc5116872327@nixpkgs.nixlore.dev>
In-Reply-To: <608661.rc5096419761@nixpkgs.nixlore.dev>
References: <608661@nixpkgs.nixlore.dev> <608661.rc5096419761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608661#discussion_r5116872327
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maki/package.nix b/pkgs/by-name/ma/maki/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [
> +    zstd
> +    aws-lc
> +  ];
> +
> +  env.MAKI_DISABLE_UPDATE = "1";

The doc says that it's only necessary to set it a build time.

> Packagers can turn both commands off, along with the startup check for a new version, by setting MAKI_DISABLE_UPDATE at build time to anything but empty or 0.

https://maki.sh/docs/cli/#maki-update-maki-rollback

If I run `maki update` I get:
> ✖ maki was installed through an external package manager and cannot update itself
