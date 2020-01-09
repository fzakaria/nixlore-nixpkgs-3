From: "ahesford" <ahesford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam_gnupg: init at fbd75b7
Date: Thu, 09 Jan 2020 15:30:04 +0000
Message-ID: <77002.rc364803155@nixpkgs.nixlore.dev>
In-Reply-To: <77002.rc364772181@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev> <77002.rc364772181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002#discussion_r364803155
X-GitHub-Login: ahesford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  preAutoreconf = ''
> +    mkdir m4
> +  '';
> +
> +  configurePhase = ''
> +    ./configure --prefix=$out --with-moduledir=$out/lib/security
> +  '';

I tried this originally, but the build failed because the shell somehow expanded "$o" to an empty string and made moduledir "ut/lib/security". The configurePhase redefinition didn't cause the same problem. It turns out that using quoted braces around "out" when using configureFlags also solves the problem, so the latest commit adopts the correct form.
