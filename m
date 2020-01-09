From: "ahesford" <ahesford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam_gnupg: init at fbd75b7
Date: Thu, 09 Jan 2020 15:30:27 +0000
Message-ID: <77002.rc364803392@nixpkgs.nixlore.dev>
In-Reply-To: <77002.rc364772281@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev> <77002.rc364772281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002#discussion_r364803392
X-GitHub-Login: ahesford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ gnupg pam ];
> +
> +  preAutoreconf = ''
> +    mkdir m4
> +  '';

It silenced a warning during the build phase, but I removed it because it doesn't cause the build to fail.
