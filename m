From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: 10.5.3 -> 10.5.4, add link to nixos test
Date: Tue, 14 Apr 2020 11:58:07 +0000
Message-ID: <85140.rc408079282@nixpkgs.nixlore.dev>
In-Reply-To: <85140.patch.01d351651973@nixpkgs.nixlore.dev>
References: <85140@nixpkgs.nixlore.dev> <85140.patch.01d351651973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85140#discussion_r408079282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
> @@ -55,4 +55,8 @@ in stdenv.mkDerivation rec {
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ nyanloutre minijackson ];
>    };
> +
> +  passthru.tests = {
> +    inherit (nixosTests) jellyfin;
> +  };

can we order the passthru attribute above `meta`? Just an aesthetic preference.
If we `nix-build` this it looks a little funny
```
nix-build -A jellyfin.tests.jellyfin
```

could you do something like
```
{
  what-this-test-does = jellyfin;
};
```

just for a bit more information about the test case?
