From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sun, 02 Jun 2019 02:31:22 +0000
Message-ID: <62137.rc289624137@nixpkgs.nixlore.dev>
In-Reply-To: <62137.rc289532543@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.rc289532543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289624137
X-GitHub-Login: tbenst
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

hmm, I'm not sure that `wrapProgram` is the right approach but I'm skeptical about changing the source, that seems hard to maintain. https://docs.python.org/3/library/ctypes.html#finding-shared-libraries shows that `LD_LIBRARY_PATH` is used, so just need to get vlc on that I believe...Is there another way to set `LD_LIBRARY_PATH`? It seems this is why the `nix-shell` approach works in https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-496641317 ?
