From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] givaro: Add darwin support
Date: Tue, 14 Aug 2018 18:41:01 +0000
Message-ID: <45001.rc210061017@nixpkgs.nixlore.dev>
In-Reply-To: <45001.patch.2ab014eb17b3@nixpkgs.nixlore.dev>
References: <45001@nixpkgs.nixlore.dev> <45001.patch.2ab014eb17b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45001#discussion_r210061017
X-GitHub-Login: mpickering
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

What do these do out of interest that makes it work?
