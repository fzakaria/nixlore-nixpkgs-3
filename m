From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Mon, 04 Nov 2019 17:18:52 +0000
Message-ID: <72747.rc342169529@nixpkgs.nixlore.dev>
In-Reply-To: <72747.patch.7c723450a186@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev> <72747.patch.7c723450a186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#discussion_r342169529
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfstrace/default.nix b/pkgs/tools/networking/nfstrace/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ json_c libpcap ncurses ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  # To build with GCC 8+ it needs:
> +  CXXFLAGS = [ "-Wno-class-memaccess" "-Wno-ignored-qualifiers" ];
> +  # CMake can't find json_c without:
> +  NIX_CFLAGS_COMPILE="-I${json_c.dev}/include/json-c";

```nix
  NIX_CFLAGS_COMPILE = [ "-I${json_c.dev}/include/json-c" ];
```
I should have written this properly in the 1st place :p
Both works but a list is easier to extend later on.
