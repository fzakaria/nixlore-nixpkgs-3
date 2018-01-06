From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix darwin build
Date: Sat, 06 Jan 2018 16:32:39 +0000
Message-ID: <33517.rc160029379@nixpkgs.nixlore.dev>
In-Reply-To: <33517.rc160023401@nixpkgs.nixlore.dev>
References: <33517@nixpkgs.nixlore.dev> <33517.rc160023401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33517#discussion_r160029379
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -121,7 +122,8 @@ everything = stdenv.mkDerivation (common // {
>    buildInputs = common.buildInputs ++ [
>      xz lzo lz4 bzip2 snappy
>      libxml2 boost judy libevent cracklib
> -  ] ++ optionals (stdenv.isLinux && !stdenv.isArm) [ numactl ];
> +  ] ++ optional (stdenv.isLinux && !stdenv.isArm) numactl
> +    ++ optional stdenv.isDarwin libiconv;

It was not sufficient because `mariadb.client` was left broken. I have fixed it in 306eefaa95aa4be433e126aa1c3f9e04ea5b8430 .
