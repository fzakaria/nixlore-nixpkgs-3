From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge: init at 1.0.4
Date: Mon, 21 Oct 2019 07:03:33 +0000
Message-ID: <71486.rc336861931@nixpkgs.nixlore.dev>
In-Reply-To: <71486.patch.5ac9eed00ca0@nixpkgs.nixlore.dev>
References: <71486@nixpkgs.nixlore.dev> <71486.patch.5ac9eed00ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71486#discussion_r336861931
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/forge/default.nix b/pkgs/development/libraries/forge/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An OpenGL interop library that can be used with ArrayFire or any other application using CUDA or OpenCL compute backend. The goal of Forge is to provide high performance OpenGL visualizations for C/C++ applications that use CUDA/OpenCL. Forge uses OpenGL >=3.3 forward compatible contexts, so please make sure you have capable hardware before trying it out";
> +    license = licenses.bsd3;
> +    homepage = https://arrayfire.com/ ;
> +    platforms = platforms.linux;
> +    maintainers = with stdenv.lib.maintainers; [ chessai ];

```suggestion
    maintainers = with maintainers; [ chessai ];
```
