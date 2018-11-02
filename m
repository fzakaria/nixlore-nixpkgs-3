From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.5 -> 1.6 (!!!!)
Date: Fri, 02 Nov 2018 23:04:19 +0000
Message-ID: <49649.rc230530380@nixpkgs.nixlore.dev>
In-Reply-To: <49649.patch.f387d757c506@nixpkgs.nixlore.dev>
References: <49649@nixpkgs.nixlore.dev> <49649.patch.f387d757c506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49649#discussion_r230530380
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -2,48 +2,25 @@
> [...]
> +  configureFlags = stdenv.lib.optional (!stdenv.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
>  
>    doInstallCheck = true;
>    installCheckTarget = "check";
>  
>    postInstallCheck = ''
> -    $bin/bin/jq --help >/dev/null
> +    $out/bin/jq --help >/dev/null

As above, this should stay `bin`.
