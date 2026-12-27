From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Sun, 27 Dec 2026 18:22:59 +0000
Message-ID: <608038.rc5067799536@nixpkgs.nixlore.dev>
In-Reply-To: <608038.rc5066437457@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev> <608038.rc5066437457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038#discussion_r5067799536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227182259.AghREB5Sbq69y9GHlq9IsJZMtfCCEoM8eITIH7chgpQ@z>

> diff --git a/pkgs/by-name/re/remote-exec/package.nix b/pkgs/by-name/re/remote-exec/package.nix
> @@ -58,6 +58,14 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  # fix pythonMetadataCheckHook failure
> +  # https://github.com/remote-cli/remote/issues/56
> +  # https://pypi.org/project/remote-exec/
> +  # https://pypi.org/project/remote-exec-api/
> +  preInstallCheck = ''
> +    pname="remote-exec-api"
> +  '';

Since no other distro has the package (https://repology.org/projects/?search=remote-exec&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=) and you don't think the name on PyPI is appropriate, I suggest `dontCheckPythonMetadata`.
