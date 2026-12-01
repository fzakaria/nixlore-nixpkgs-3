From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ilspycmd: fix version scripts and enable tests
Date: Tue, 01 Dec 2026 15:27:10 +0000
Message-ID: <596145.rc4756482062@nixpkgs.nixlore.dev>
In-Reply-To: <596145.patch.3aacdeb5f7e5@nixpkgs.nixlore.dev>
References: <596145@nixpkgs.nixlore.dev> <596145.patch.3aacdeb5f7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596145#discussion_r4756482062
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201152710.hanLQFSEkl16NXGsdlf26hlO8q8PV6z2oJ96Acxx_zw@z>

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -23,15 +24,36 @@ buildDotnetModule.override
> [...]
>      };
>  
> +    postPatch = ''
> +      # trick git into thinking there's a repo
> +      # and populate .git with the minimal necessary
> +      # info to make the version scripts happy
> +      mkdir -p .git/refs/heads
> +      mkdir -p .git/objects

```suggestion
      mkdir -p .git/{objects,refs/heads}
```

Nit, just for your consideration.
