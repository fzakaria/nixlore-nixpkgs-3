From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execlineb: change execlineb wrapper to C script
Date: Fri, 18 Oct 2019 22:30:16 +0000
Message-ID: <71357.rc336697006@nixpkgs.nixlore.dev>
In-Reply-To: <71357.patch.f0d2d9ccc45c@nixpkgs.nixlore.dev>
References: <71357@nixpkgs.nixlore.dev> <71357.patch.f0d2d9ccc45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71357#discussion_r336697006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/execline/default.nix b/pkgs/tools/misc/execline/default.nix
> @@ -43,29 +43,28 @@ let
> [...]
> -      ''${eldir}/importas oldpath PATH
> -      ''${eldir}/export PATH "''${eldir}:''${oldpath}"
> -      ''${eldir}/execlineb $@
> -    '';
> +  # It is implemented as a C script, because on non-Linux,
> +  # nested shebang lines are not supported.
> +  execlineb-with-builtins-drv = runCommandCC "execlineb" {} ''
> +    substitute \

Now that it is a C programs, could we perhaps use constants and  `-D` flags?
