From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmt: init at 1.17
Date: Mon, 16 Mar 2020 17:53:01 +0000
Message-ID: <82683.rc393208074@nixpkgs.nixlore.dev>
In-Reply-To: <82683.patch.05056c0c0c5f@nixpkgs.nixlore.dev>
References: <82683@nixpkgs.nixlore.dev> <82683.patch.05056c0c0c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82683#discussion_r393208074
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmt/default.nix b/pkgs/applications/audio/cmt/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    substituteInPlace Makefile --replace /usr/lib $out/lib
> +    mkdir -p $out/lib/ladspa
> +    make install
> +  '';
> +
> +  buildInputs = [ ladspaH ];

generally inputs are listed before phases, and you should prefer to use the pre/post hooks over writing new phases:

```suggestion
  buildInputs = [ ladspaH ];

  preBuild = ''
    cd src
  '';

  installFlags = [ "INSTALL_PLUGINS_DIR=${placeholder "out"}/lib/ladspa" ];
  preInstall = ''
    mkdir -p $out/lib/ladspa
  '';
```
