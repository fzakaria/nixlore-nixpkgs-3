From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Thu, 29 Sep 2016 12:45:49 +0000
Message-ID: <19073.rc81127162@nixpkgs.nixlore.dev>
In-Reply-To: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81127162
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +     cp  ./api/target/scala-2.11/bgeapi-assembly-1.0.jar $out
> +     cp api/bgeapi $out/bin/
> +     wrapProgram $out/bin/bge --suffix LD_LIBRARY_PATH : ${stdenv.cc.cc.lib}/lib                 
> +    '';
> +
> +    src = fetchgit {
> +    url = "git://github.com/bitcoinprivacy/Bitcoin-Graph-Explorer.git";
> +    rev = "080bd1f";

If the release was tagged you can also use the tag name here
