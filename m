From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible: Update to latest supported releases
Date: Fri, 02 Nov 2018 11:37:42 +0000
Message-ID: <48082.rc230345464@nixpkgs.nixlore.dev>
In-Reply-To: <48082.rc230211334@nixpkgs.nixlore.dev>
References: <48082@nixpkgs.nixlore.dev> <48082.rc230211334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48082#discussion_r230345464
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
> @@ -19,6 +19,10 @@ pythonPackages.buildPythonPackage rec {
>      patchShebangs bin/ansible-lint
>    '';
>  
> +   preBuild = ''
> +     export HOME="$TMP"

not sure, see original PR message
