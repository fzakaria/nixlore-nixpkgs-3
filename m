From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cri-o, buildah: add wrappers
Date: Mon, 25 May 2020 01:36:40 +0000
Message-ID: <86637.rc429700041@nixpkgs.nixlore.dev>
In-Reply-To: <86637.rc429697061@nixpkgs.nixlore.dev>
References: <86637@nixpkgs.nixlore.dev> <86637.rc429697061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86637#discussion_r429700041
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buildah/wrapper.nix b/pkgs/development/tools/buildah/wrapper.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +} ''
> +  ln -s ${buildah.man} $man
> +
> +  mkdir -p $out/bin
> +  ln -s ${buildah-unwrapped}/share $out/share
> +  makeWrapper ${buildah-unwrapped}/bin/buildah $out/bin/buildah \
> +    --prefix PATH : ${binPath}

This and the top-level `-unwrapped` are duplicated from `podman`.

For now I'd like to keep them as duplicates so they are easier to merge into one wrapper. I'm looking at doing that after adding some tests.
