From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bcolz init at 1.1.2
Date: Thu, 21 Sep 2017 06:36:11 +0000
Message-ID: <29627.rc140158865@nixpkgs.nixlore.dev>
In-Reply-To: <29627.patch.ebb565600161@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev> <29627.patch.ebb565600161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627#discussion_r140158865
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3677,6 +3677,24 @@ in {
> [...]
> +      sha256 = "0ws0b9p1r4gcxic7fm8clm2q2ily3bd6i4giczw4s6gv5ilk7ds2";
> +    };
> +
> +    propagatedBuildInputs = with self; [ numpy mock ];
> +    buildInputs = with self; [ numpy ];
> +
> +    meta = {
> +      description = "A columnar data container that can be compressed.";

Description should have no period at the end. https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
