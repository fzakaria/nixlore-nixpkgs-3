From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sat, 16 Oct 2021 16:37:16 +0000
Message-ID: <80528.rc730284773@nixpkgs.nixlore.dev>
In-Reply-To: <80528.patch.29018e4b90b4@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.patch.29018e4b90b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r730284773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -99,6 +99,63 @@ with self; {
> [...]
> +    propagatedBuildInputs = [ lua ];
> +
> +    meta = with stdenv.lib; {
> +      homepage = "https://github.com/luvit/luv";
> +      description = "Bare libuv bindings for lua";
> +      license = {
> +        fullName = "Apache 2.0";
> +      };

```suggestion
      license = licenses.asl20;
```
