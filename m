From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lxd: 3.13 -> 3.18
Date: Wed, 02 Oct 2019 04:57:46 +0000
Message-ID: <70209.rc330371832@nixpkgs.nixlore.dev>
In-Reply-To: <70209.patch.f50247d4df9b@nixpkgs.nixlore.dev>
References: <70209@nixpkgs.nixlore.dev> <70209.patch.f50247d4df9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70209#discussion_r330371832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libco-canonical/default.nix b/pkgs/development/libraries/libco-canonical/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "libco";
> +    rev = "v${version}";
> +    sha256 = "03a0fq8f8gc4hjzcf0zsjib4mzag47rxrrg9b5r6bx53vj5rhj78";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "PREFIX=${ placeholder "out"}" ];
```
