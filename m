From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Tue, 21 May 2019 11:05:47 +0000
Message-ID: <61653.rc285969323@nixpkgs.nixlore.dev>
In-Reply-To: <61653.rc285800160@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.rc285800160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r285969323
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -44,6 +44,12 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
>    ];
>  
> +  postInstall = ''
> +    for i in $out/bin/*; do
> +      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"

`buildPythonPath "$buildInputs"` generates a cleaned up `program_PYTHONPATH` variable containing the `PYTHONPATH`.
```
/nix/store/sm0x0zxv583a73hlcbj8rg3famla552a-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/r0zzxla0nbwp3mfn4j0gckz2llkyza2m-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/07lmhxfm62kqdh38w2j5skv27rfqpg5x-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
```
Because sip is missing in `krita`'s and `pyqt5`'s `buildInputs` and `propagatedBuildInputs` respectively it ends up not being added. (and krita once again complains about it missing (as it seems to be a runtime dependency it should probably go into `buildInputs` anyways))
For some reason setuptools is included though.
