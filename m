From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix darwin build
Date: Sat, 06 Jan 2018 11:46:25 +0000
Message-ID: <33517.rc160023954@nixpkgs.nixlore.dev>
In-Reply-To: <33517.rc160023401@nixpkgs.nixlore.dev>
References: <33517@nixpkgs.nixlore.dev> <33517.rc160023401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33517#discussion_r160023954
X-GitHub-Login: LnL7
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

That also worked, just did the minimal stuff to get it working.
