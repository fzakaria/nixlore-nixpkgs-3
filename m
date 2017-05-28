From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pywinrm: 0.1.1 -> 0.2.2
Date: Sun, 28 May 2017 06:37:41 +0000
Message-ID: <26161.rc118834047@nixpkgs.nixlore.dev>
In-Reply-To: <26161.patch.c5b1a9da4bdf@nixpkgs.nixlore.dev>
References: <26161@nixpkgs.nixlore.dev> <26161.patch.c5b1a9da4bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26161#discussion_r118834047
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15552,6 +15552,32 @@ in {
> [...]
> +    name = "ntlm-auth-${version}";
> +
> +    src = pkgs.fetchurl {
> +      url = "https://github.com/jborean93/ntlm-auth/archive/v${version}.tar.gz";
> +      sha256 = "12cwv0ywlfvspnpjlc49yccnzp7ijvjwrzhl31wzb0y4kqgzzxx0";
> +    };
> +
> +    buildInputs = with self; [ mock pytest unittest2 ];

checkInputs
