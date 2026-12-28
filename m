From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Mon, 28 Dec 2026 21:02:42 +0000
Message-ID: <608038.rc5078819041@nixpkgs.nixlore.dev>
In-Reply-To: <608038.rc5066437457@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev> <608038.rc5066437457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038#discussion_r5078819041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228210242.rhuLyqLKXju0nqA434H4WxWgpvmo2ttPaWrLNEoKBXo@z>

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

> dontCheckPythonMetadataName

That doesn't work, the name is needed to retrieve the metadata.
We could introduce something like `pythonMetadataCheckName` to override the default pname.
