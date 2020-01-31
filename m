From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: init at 2.1.1
Date: Fri, 31 Jan 2020 05:53:59 +0000
Message-ID: <78915.rc373325541@nixpkgs.nixlore.dev>
In-Reply-To: <78915.patch.4c806dc7338c@nixpkgs.nixlore.dev>
References: <78915@nixpkgs.nixlore.dev> <78915.patch.4c806dc7338c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78915#discussion_r373325541
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    inherit version;
> +    description = "Header-only C++ HDF5 interface";
> +    license = licenses.boost;
> +    homepage = https://bluebrain.github.io/HighFive/ ;
> +    platforms = platforms.unix;
> +    maintainers = with stdenv.lib.maintainers; [ robertodr ];

```suggestion
    maintainers = with maintainers; [ robertodr ];
```
