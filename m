From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Mon, 24 Feb 2020 13:14:27 +0000
Message-ID: <78143.rc383257242@nixpkgs.nixlore.dev>
In-Reply-To: <78143.rc383028182@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.rc383028182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r383257242
X-GitHub-Login: mtreca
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

Good point. Done.
