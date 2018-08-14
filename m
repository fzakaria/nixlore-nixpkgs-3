From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] givaro: Add darwin support
Date: Tue, 14 Aug 2018 21:07:41 +0000
Message-ID: <45001.rc210104049@nixpkgs.nixlore.dev>
In-Reply-To: <45001.rc210061017@nixpkgs.nixlore.dev>
References: <45001@nixpkgs.nixlore.dev> <45001.rc210061017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45001#discussion_r210104049
X-GitHub-Login: LnL7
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

I added some more detailed explanation about this to the manual in https://github.com/NixOS/nixpkgs/pull/44248
