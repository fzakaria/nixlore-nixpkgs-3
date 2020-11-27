From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsduck: init at 3.19-1520
Date: Fri, 27 Nov 2020 17:55:37 +0000
Message-ID: <78131.rc531717935@nixpkgs.nixlore.dev>
In-Reply-To: <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev> <78131.patch.fc36de4a3dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131#discussion_r531717935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -r ${dtapi}/* dektec/LinuxSDK/DTAPI/
> +
> +    # Disable automatic downloading or unpacking of dtapi
> +    sed -i 's/^dtapi:.*/dtapi:/g' dektec/Makefile
> +  '';
> +
> +  buildInputs = [ curl linuxHeaders ];
> +  nativeBuildInputs = [ curl makeWrapper ]; # Makefile calls curl-config

```suggestion
  # Makefile calls curl-config
  nativeBuildInputs = [ curl makeWrapper ];

  buildInputs = [ curl linuxHeaders ];
```
