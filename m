From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Sun, 27 Dec 2026 23:18:23 +0000
Message-ID: <608038.rc5069009439@nixpkgs.nixlore.dev>
In-Reply-To: <608038.rc5066437457@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev> <608038.rc5066437457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038#discussion_r5069009439
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227231823.Sa_mGjVJic-IktcFllPt5zKlAQLeu0u-6nZaA32ssj0@z>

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

This still lets us test the version, so I'm starting to prefer this maybe-not-a-hack-anyway approach
