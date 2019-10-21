From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge: init at 1.0.4
Date: Mon, 21 Oct 2019 16:41:52 +0000
Message-ID: <71486.rc337122158@nixpkgs.nixlore.dev>
In-Reply-To: <71486.patch.5ac9eed00ca0@nixpkgs.nixlore.dev>
References: <71486@nixpkgs.nixlore.dev> <71486.patch.5ac9eed00ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71486#discussion_r337122158
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/forge/default.nix b/pkgs/development/libraries/forge/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    glfw3
> +    SDL2
> +    cudatoolkit
> +    arrayfire
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An OpenGL interop library that can be used with ArrayFire or any other application using CUDA or OpenCL compute backend.";

(nitpick)
Manual recommends to remove any trailing dot in the short `description`

```suggestion
    description = "An OpenGL interop library that can be used with ArrayFire or any other application using CUDA or OpenCL compute backend";
```
