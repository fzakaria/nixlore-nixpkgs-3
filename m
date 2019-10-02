From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 0.5.0
Date: Wed, 02 Oct 2019 07:40:52 +0000
Message-ID: <67542.rc330407827@nixpkgs.nixlore.dev>
In-Reply-To: <67542.patch.e38f32a468c7@nixpkgs.nixlore.dev>
References: <67542@nixpkgs.nixlore.dev> <67542.patch.e38f32a468c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67542#discussion_r330407827
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  cmakeDir = "../cmake";
> +
> +  cmakeFlags = [
> +    "-Donnxruntime_USE_OPENMP=ON"
> +    "-Donnxruntime_BUILD_SHARED_LIB=ON"
> +    "-Donnxruntime_USE_LTO=ON"

I think the option is [`ENABLE_LTO` and on by default](https://github.com/microsoft/onnxruntime/blob/v0.5.0/cmake/CMakeLists.txt#L73):
```suggestion
    "-Donnxruntime_ENABLE_LTO=ON"
```
