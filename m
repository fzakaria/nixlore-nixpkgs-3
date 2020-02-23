From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Sun, 23 Feb 2020 18:41:13 +0000
Message-ID: <78143.rc383028182@nixpkgs.nixlore.dev>
In-Reply-To: <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r383028182
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0kqn6xb85jfmhvvbd2lasnci46p2pcwy0wq233za9h7xwfr49f7d";
> +  };
> +
> +  configurePhase = ''
> +    mkdir m4
> +    ./autogen.sh
> +    ./configure --with-moduledir="$out"/lib/security
> +  '';

After looking at upstraem's `autogen.sh`, `autoreconfHook` should work out of the box. So please remove this and if the only thing left from this is the requested `./configure` command, use:

```
  configureFlags = [
    "--with-moduledir=${placeholder "out"}/lib/security"
  ];
```
