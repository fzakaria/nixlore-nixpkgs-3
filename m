From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 08:12:18 +0000
Message-ID: <76994.rc427111466@nixpkgs.nixlore.dev>
In-Reply-To: <76994.rc427103581@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev> <76994.rc427103581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#discussion_r427111466
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
> +  };
> +
> +  # The cubical library has several `Everything.agda` files, which are
> +  # compiled through the make file they provide.
> +  nativeBuildInputs = [ (ghcWithPackages (self: [ ])) ];
> +  buildPhase = ''
> +    patchShebangs

No I just added it temporarily while I was matching what the `standard-library` when first making the changes to the new agda setup.

Removed.
