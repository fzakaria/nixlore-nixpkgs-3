From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 20:19:44 +0000
Message-ID: <64319.rc300788910@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300788910
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [makeWrapper python cmake];
> +  buildInputs = [libffi];
> +
> +  cmakeFlags = [
> +    "-DLLVM_ENABLE_FFI=ON"
> +    "-DLLVM_ENABLE_RTTI=ON"
> +    "-DLLVM_INSTALL_UTILS=ON"
> +    "-DCMAKE_BUILD_TYPE=Release"

The "CMAKE_BUILD_TYPE" option is already provided by the setup hook of `cmake`.
