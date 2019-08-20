From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Tue, 20 Aug 2019 19:54:28 +0000
Message-ID: <66496.rc315874329@nixpkgs.nixlore.dev>
In-Reply-To: <66496.patch.92442b4377bc@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev> <66496.patch.92442b4377bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#discussion_r315874329
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -55,12 +59,14 @@ let
>        cp build/pause/pause "$pause/bin/pause"
>        cp -R docs/man/man1 "$man/share/man"
> 
> +      ${optionalString ((builtins.compareVersions version "1.15") < 0) ''

Hmm. Our tests (and probably users) still depend on kube-addon-manager? The only thing you need to remove for 1.15 is `namespace.yaml`.
