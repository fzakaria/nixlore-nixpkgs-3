From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 06:51:08 +0000
Message-ID: <75900.rc359708752@nixpkgs.nixlore.dev>
In-Reply-To: <75900.patch.11460d4cac3a@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.patch.11460d4cac3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r359708752
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23581,10 +23581,14 @@ in
> [...]
>  
> +  last = callPackage ../applications/science/biology/last { };
> +
>    macse = callPackage ../applications/science/biology/macse { };
>  
>    migrate = callPackage ../applications/science/biology/migrate { };
>  
> +  minia = callPackage ../applications/science/biology/minia { };

may be good to use a compatible range of boost, in case the default gets changed to something like boost_171
```suggestion
  minia = callPackage ../applications/science/biology/minia {
    boost = boost16x;
  };
```
