From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Sat, 08 May 2021 12:03:41 +0000
Message-ID: <80068.rc628742675@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc613275987@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc613275987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r628742675
X-GitHub-Login: jbedo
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

If we're happy to change the behaviour from creating a tarball at $out to $out/layer.tar then it seems reasonable to just touch them and leave them empty? To maintain previous behaviour with a tarball at `$out` we could wrap this result in another derivation that copies out `layer.tar`. This would leave `runWithOverlay` unmodified, but double the disk usage of `exportImage`.
