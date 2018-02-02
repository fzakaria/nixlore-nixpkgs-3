From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: init at a10
Date: Fri, 02 Feb 2018 00:36:28 +0000
Message-ID: <34386.rc165530748@nixpkgs.nixlore.dev>
In-Reply-To: <34386.rc165530005@nixpkgs.nixlore.dev>
References: <34386@nixpkgs.nixlore.dev> <34386.rc165530005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34386#discussion_r165530748
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "LookingGlass";
> +    rev = version;
> +    sha256 = "10jxnkrvskjzkg86iz3hnb5v91ykzx6pvcnpy1v4436g5f2d62wn";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ SDL SDL2 SDL2_ttf openssl spice_protocol fontconfig

Apparently, only these seem to be used:

```ShellSession
$ nix-store --query --references $(nix-build -A looking-glass-client)
/nix/store/z0b60y0khix9jb74ka56gw7b7n9s8awx-glibc-2.26-131
/nix/store/giigsd4cy3mb40v67albhiwc63s9djjj-freetype-2.7.1
/nix/store/2x3ia1b25g1wbmyks1llh9ns9qha7chw-fontconfig-2.12.1-lib
/nix/store/rb4vsahgqn5q4nq5k01vfqi6aiin4ax8-libX11-1.6.5
/nix/store/jp8i5dski55f02cn2xiyw0dpb3xn8xi0-mesa-noglu-17.2.8
/nix/store/gjdf0gwada330nyjmnzyrnz5vbhscn5a-glu-9.0.0
/nix/store/j705knck72ps4gpzk2jiswxj5nibxnqv-openssl-1.0.2n
/nix/store/pan0vwrvh40ciqfyjzrdjl9bxwbgc3jw-SDL2-2.0.7
/nix/store/v4g1iqhh5y35ccc73bs82flijyvva2ys-SDL2_ttf-2.0.14
```
