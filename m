From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Wed, 12 Jul 2017 22:46:52 +0000
Message-ID: <27344.rc127091558@nixpkgs.nixlore.dev>
In-Reply-To: <27344.rc127088762@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev> <27344.rc127088762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#discussion_r127091558
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/libosmocore/default.nix b/pkgs/applications/misc/libosmocore/default.nix
> @@ -1,30 +1,33 @@
> [...]
>    };
>  
> +  propagatedBuildInputs = [
> +    talloc
> +  ];
>    buildInputs = [
> -    autoreconfHook pcsclite pkgconfig
> +    autoreconfHook pkgconfig git

Nope, git isn't required. I added it while resolving a few compilation errors and never removed it
