From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Tue, 29 Dec 2026 15:59:32 +0000
Message-ID: <608038.rc5087972623@nixpkgs.nixlore.dev>
In-Reply-To: <608038.rc5066437457@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev> <608038.rc5066437457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038#discussion_r5087972623
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

We agreed in https://github.com/NixOS/nixpkgs/pull/546295 that such an an escape hatch would [give an easy way out](https://github.com/NixOS/nixpkgs/pull/546295#issuecomment-5092944871) which we did not want. I'll push a commit that sets `dontCheckPythonMetadata`.
