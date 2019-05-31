From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Fri, 31 May 2019 20:01:23 +0000
Message-ID: <62137.rc289532543@nixpkgs.nixlore.dev>
In-Reply-To: <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.patch.6b9a6f29b7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289532543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  propagatedBuildInputs =  with python3Packages; [
> +    pycairo
> +    pygobject3
> +    python-vlc
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/pympress \

It might be better to patch python-vlc a source:

https://github.com/oaubert/python-vlc/blob/b61a1c1840f470ed36f36c41040ef3479acd29b8/generated/dev/vlc.py#L193

We do that for other bindings:

https://github.com/NixOS/nixpkgs/blob/7a91369508f1d03c343e4a31f73149d84892c6bf/pkgs/development/python-modules/pyogg/default.nix#L17-L28
