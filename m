From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Sun, 27 Dec 2026 13:18:50 +0000
Message-ID: <608038.rc5066467461@nixpkgs.nixlore.dev>
In-Reply-To: <608038.rc5066437457@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev> <608038.rc5066437457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038#discussion_r5066467461
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227131850.1EtqIhuXKqO83FmmJkN71QnzimFCUTfFwks48xYOlLM@z>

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

Huh, this is the exact fix that I in https://github.com/NixOS/nixpkgs/pull/546295 wrote of as a hack :melting_face: 

The alternative is to rename the package and its attrpath to `remote-exec-api`, but my gut feeling for some reason really dislikes that. _(It's not an API in any shape or form)_

@dotlambda, this is not in python3Packages so a match between pname and the attrpath is not required, but still i want to pick your brain on this. What do you prefer in this case?
