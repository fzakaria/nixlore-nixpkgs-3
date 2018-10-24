From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sh: 1.11 -> 1.12.14
Date: Wed, 24 Oct 2018 13:28:44 +0000
Message-ID: <48892.rc227787626@nixpkgs.nixlore.dev>
In-Reply-To: <48892.patch.5e4fd34cfe9d@nixpkgs.nixlore.dev>
References: <48892@nixpkgs.nixlore.dev> <48892.patch.5e4fd34cfe9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48892#discussion_r227787626
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6729,18 +6729,25 @@ in {
> [...]
> -      sha256 = "590fb9b84abf8b1f560df92d73d87965f1e85c6b8330f8a5f6b336b36f0559a4";
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "1z2hx357xp3v4cv44xmqp7lli3frndqpyfmpbxf7n76h7s1zaaxm";
>      };
>  
> -    doCheck = false;
> +    buildInputs = with self; [ coverage ];

checkInputs
