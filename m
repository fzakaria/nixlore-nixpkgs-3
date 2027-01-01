From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inkcut: disable pythonMetadataCheckHook
Date: Fri, 01 Jan 2027 15:16:16 +0000
Message-ID: <609423.rc5117266139@nixpkgs.nixlore.dev>
In-Reply-To: <609423.rc5111644296@nixpkgs.nixlore.dev>
References: <609423@nixpkgs.nixlore.dev> <609423.rc5111644296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609423#discussion_r5117266139
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
> @@ -56,6 +56,10 @@ python3.pkgs.buildPythonApplication rec {
>      "inkcut.preview"
>    ];
>  
> +  # Until https://github.com/inkcut/inkcut/issues/461
> +  # is resolved (likely next post-2.1.8 release)
> +  dontCheckPythonMetadata = true;

I'll add that suggestion to the instructions at https://github.com/NixOS/nixpkgs/issues/608011

In this case that gives me
```
Executing pyprojectVersionPatchPhase
Traceback (most recent call last):
  File "/nix/store/2vag7l00xmrqbxj67k8c2wix9isgp9j7-pyproject-version-patch-hook.py", line 11, in <module>
    with open('pyproject.toml', 'r') as f:
         ~~~~^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'pyproject.toml'
```
though
