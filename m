From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-overlayfs: init at 0.2
Date: Sun, 30 Dec 2018 12:24:37 +0000
Message-ID: <53072.rc244532697@nixpkgs.nixlore.dev>
In-Reply-To: <53072.patch.f1f9543768b8@nixpkgs.nixlore.dev>
References: <53072@nixpkgs.nixlore.dev> <53072.patch.f1f9543768b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53072#discussion_r244532697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-overlayfs/default.nix b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +let
> +  version = "0.2";
> +in
> +  pkgs.stdenv.mkDerivation {
> +    name = "fuse-overlayfs-${version}";
> +
> +    src = fetchTarball {

Use `fetchFromGitHub`.
