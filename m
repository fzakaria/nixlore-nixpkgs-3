From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 14 Apr 2021 14:02:46 +0000
Message-ID: <80068.rc613275987@nixpkgs.nixlore.dev>
In-Reply-To: <80068.patch.1a0edf135a30@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.patch.1a0edf135a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r613275987
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -281,9 +281,13 @@ rec {
>        '');
>      in
>      runCommand name {} ''
> -      mkdir -p $out
>        cd ${result}
> -      cp layer.tar json VERSION $out

Why was this added in the first place?
Your fix is probably fine for `exportImage`, but this completely breaks the use-case of just running a container (virtual-machine, but same difference) and copying something out of it. I'm not too deep into docker or nixpkgs's dockerTools, but the need to output a tar archive and these two files from this seems pretty arbitrary.
