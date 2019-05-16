From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Thu, 16 May 2019 17:03:55 +0000
Message-ID: <61438.rc284807965@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.72330fc275a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r284807965
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +   gcc8
> +   boost
> +   git
> +   systemd
> +   gnutls
> +   cmake
> +   makeWrapper
> +   ninja

Tools that are only needed at build time like ninja, makeWrapper, etc. should go into `nativeBuildInputs`
