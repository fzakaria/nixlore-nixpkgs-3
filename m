From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin3: 1.22.1 -> 1.22.2
Date: Thu, 12 Oct 2017 10:22:51 +0000
Message-ID: <30329.rc144248857@nixpkgs.nixlore.dev>
In-Reply-To: <30329.patch.52bedcb14b30@nixpkgs.nixlore.dev>
References: <30329@nixpkgs.nixlore.dev> <30329.patch.52bedcb14b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30329#discussion_r144248857
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgadmin/default.nix b/pkgs/applications/misc/pgadmin/default.nix
> @@ -2,17 +2,19 @@
> [...]
> +    sha256 = "1b24b356h8z188nci30xrb57l7kxjqjnh6dq9ws638phsgiv0s4v";
>    };
>  
>    enableParallelBuilding = true;
>  
>    buildInputs = [ postgresql wxGTK openssl zlib ];
>  
> +  patches = [ ./843344.patch ];

Why dont you use `fetchpatch` instead ?

This would be:

```
  patches = [
    (fetchpatch {
     sha256 = "09hp7s3zjz80rpx2j3xyznwswwfxzi70z7c05dzrdk74mqjjpkfk";
     name = "843344.patch";
     url = "https://sources.debian.net/data/main/p/pgadmin3/1.22.2-1/debian/patches/843344";
    })
  ];
```

and avoids to put the patch itself within nixpkgs.
