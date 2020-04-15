From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: fix --version output
Date: Wed, 15 Apr 2020 06:01:00 +0000
Message-ID: <85269.rc408599029@nixpkgs.nixlore.dev>
In-Reply-To: <85269.patch.6d3eaa0527fc@nixpkgs.nixlore.dev>
References: <85269@nixpkgs.nixlore.dev> <85269.patch.6d3eaa0527fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85269#discussion_r408599029
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -28,6 +57,9 @@ buildGoPackage rec {
>    buildPhase = ''
>      cd go/src/${goPackagePath}
>      patchShebangs .
> +    # 'make binaries' calls git to embed the commit and version, fake that out
> +    export VERSION=${version}
> +    export GIT_COMMIT=${commit}
>      make binaries

This could be `make VERSION=${version} GIT_COMMIT=${commit} binaries`
