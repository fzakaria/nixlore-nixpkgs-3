From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.8.0 -> 0.9.0
Date: Thu, 30 Jan 2020 11:54:39 +0000
Message-ID: <78782.rc372906985@nixpkgs.nixlore.dev>
In-Reply-To: <78782.rc372894049@nixpkgs.nixlore.dev>
References: <78782@nixpkgs.nixlore.dev> <78782.rc372894049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78782#discussion_r372906985
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -9,36 +10,46 @@
> [...]
> +  cargoTestFlags = lib.optional withTestBinaries "--features test-bins";
>  
>    preCheck = ''
>      export HOME=$TMPDIR
>    '';
>  
> -  meta = with stdenv.lib; {
> +  checkPhase = ''

`checkPhase` override is the only way for now, so it can stay.
