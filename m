From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 08:13:56 +0000
Message-ID: <76994.rc427112487@nixpkgs.nixlore.dev>
In-Reply-To: <76994.rc427103788@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev> <76994.rc427103788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#discussion_r427112487
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "agda";
> +    rev = "v${version}";
> +    sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
> +  };
> +
> +  # The cubical library has several `Everything.agda` files, which are
> +  # compiled through the make file they provide.
> +  nativeBuildInputs = [ (ghcWithPackages (self: [ ])) ];

I agree. I had it this way while I was debugging. I'll remove this once the build is working with no packages.
