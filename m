From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipykernel: fix permissions when installing kernels
Date: Wed, 12 Dec 2018 17:23:37 +0000
Message-ID: <51906.rc241109149@nixpkgs.nixlore.dev>
In-Reply-To: <51906.patch.e351c2b7fe9d@nixpkgs.nixlore.dev>
References: <51906@nixpkgs.nixlore.dev> <51906.patch.e351c2b7fe9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51906#discussion_r241109149
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
> @@ -23,6 +23,8 @@ buildPythonPackage rec {
>    checkInputs = [ pytest nose ];
>    propagatedBuildInputs = [ ipython jupyter_client traitlets tornado ];
>  
> +  patches = [ ./ipykernel_writable_temp.patch ];

```suggestion
  # https://github.com/ipython/ipykernel/pull/377
  patches = [ 
    (fetchpatch { 
      url = "https://github.com/ipython/ipykernel/commit/a3bf849dbd368a1826deb9dfc94c2bd3e5ed04fe.patch"; 
      sha256 = "...";
    })
  ];
```

and add `fetchpatch` to the header.
