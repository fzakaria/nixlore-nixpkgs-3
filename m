From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Thu, 29 Sep 2016 12:45:25 +0000
Message-ID: <19073.rc81127061@nixpkgs.nixlore.dev>
In-Reply-To: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81127061
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +     cp  ./target/scala-2.11/bge-assembly-3.1.jar $out
> +     cp bge $out/bin/
> +     cp  ./api/target/scala-2.11/bgeapi-assembly-1.0.jar $out
> +     cp api/bgeapi $out/bin/
> +     wrapProgram $out/bin/bge --suffix LD_LIBRARY_PATH : ${stdenv.cc.cc.lib}/lib                 
> +    '';
> +
> +    src = fetchgit {

it's better to use fetchFromGithub because the output is more predictable (it fetches the package from a .tar.gz instead of using git)
