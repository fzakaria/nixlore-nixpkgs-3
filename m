From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] givaro: Add darwin support
Date: Tue, 14 Aug 2018 19:10:34 +0000
Message-ID: <45001.rc210070607@nixpkgs.nixlore.dev>
In-Reply-To: <45001.rc210061017@nixpkgs.nixlore.dev>
References: <45001@nixpkgs.nixlore.dev> <45001.rc210061017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45001#discussion_r210070607
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/givaro/default.nix b/pkgs/development/libraries/givaro/default.nix
> @@ -28,12 +32,16 @@ stdenv.mkDerivation rec {
>      "--disable-fma"
>      "--disable-fma4"
>    ];
> -  doCheck = true;
> +
> +  # needed for darwin
> +  doInstallCheck = true;
> +  installCheckTarget = "check";

The tests are linked such that they look for the dylib file in the nix store, in the place where it will be installed. These make it so the tests get run *after* `installPhase`, so the dylib is actually there, otherwise it segfaults because it can't find it. I'm not sure why this only happens on darwin.
