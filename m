From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efitools: init at 1.9.2
Date: Tue, 22 Jan 2019 14:59:57 +0000
Message-ID: <54471.rc249814732@nixpkgs.nixlore.dev>
In-Reply-To: <54471.patch.2707a6d4811d@nixpkgs.nixlore.dev>
References: <54471@nixpkgs.nixlore.dev> <54471.patch.2707a6d4811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54471#discussion_r249814732
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/efitools/default.nix b/pkgs/tools/security/efitools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    perl
> +    perlPackages.FileSlurp
> +    help2man
> +  ];
> +
> +  src = fetchgit {
> +    url = "git://git.kernel.org/pub/scm/linux/kernel/git/jejb/efitools.git";
> +    rev = "refs/tags/v${version}";

Just `v${version}` will do it.
