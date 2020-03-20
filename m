From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: Add metadata from lutris-unwrapped also to lutris
Date: Fri, 20 Mar 2020 23:29:08 +0000
Message-ID: <81107.rc395931017@nixpkgs.nixlore.dev>
In-Reply-To: <81107.patch.b737ddbac4ba@nixpkgs.nixlore.dev>
References: <81107@nixpkgs.nixlore.dev> <81107.patch.b737ddbac4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81107#discussion_r395931017
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
> @@ -113,5 +113,13 @@ in buildFHSUserEnv {
>      mkdir -p $out/share
>      ln -sf ${lutris-unwrapped}/share/applications $out/share
>      ln -sf ${lutris-unwrapped}/share/icons $out/share
> +    ln -s $out/bin/lutris-${lutris-unwrapped.version} $out/bin/lutris

This is not a metadata change. Please move it to separate commit.
