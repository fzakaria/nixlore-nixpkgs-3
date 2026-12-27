From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Sun, 27 Dec 2026 13:11:48 +0000
Message-ID: <608038.rc5066437457@nixpkgs.nixlore.dev>
In-Reply-To: <608038.patch.f245aee319f8@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev> <608038.patch.f245aee319f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038#discussion_r5066437457
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227131148.BayZOU04s1dbWjIAqqnvsBMqMf5cE4IQscmHKYT9AFc@z>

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

Oh this is quite creative, but shouldn't we use either `dontCheckPythonMetadata` or `pname` change instead?
