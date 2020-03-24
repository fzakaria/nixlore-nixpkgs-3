From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Tue, 24 Mar 2020 17:26:49 +0000
Message-ID: <82082.rc397333241@nixpkgs.nixlore.dev>
In-Reply-To: <82082.rc397316850@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.rc397316850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r397333241
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    "-DUSE_BACKEND=CUDA"
> +  ] ++ lib.optionals (!cudaSupport) [
> +    "-DUSE_BACKEND=OPENCL"
> +  ] ++ lib.optionals useTcmalloc [
> +    "-DUSE_TCMALLOC=ON"
> +  ];
> +
> +  preConfigure = ''

Nope, you were correct, my comment is wrong.
