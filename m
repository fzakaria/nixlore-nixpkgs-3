From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waifu2x-converter-cpp: init at 5.2.4
Date: Mon, 29 Apr 2019 20:08:06 +0000
Message-ID: <60399.rc279518551@nixpkgs.nixlore.dev>
In-Reply-To: <60399.patch.e8284c77c922@nixpkgs.nixlore.dev>
References: <60399@nixpkgs.nixlore.dev> <60399.patch.e8284c77c922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60399#discussion_r279518551
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
> @@ -0,0 +1,34 @@
> +{ cmake, fetchFromGitHub, opencv3, stdenv, opencl-headers
> +, cudaSupport ? false, cudatoolkit ? null
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "waifu2x-converter-cpp-${version}";

```suggestion
  pname = "waifu2x-converter-cpp";
```
Nix will do the rest on its own
