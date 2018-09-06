From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: init at 3.1.0
Date: Thu, 06 Sep 2018 20:04:13 +0000
Message-ID: <46111.rc215759335@nixpkgs.nixlore.dev>
In-Reply-To: <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
References: <46111@nixpkgs.nixlore.dev> <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46111#discussion_r215759335
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "noti";
> +    rev = "${version}";
> +    sha256 = "1chsqfqk0pnhx5k2nr4c16cpb8m6zv69l1jvv4v4903zgfzcm823";
> +  };
> +
> +  goPackagePath = "github.com/variadico/noti";
> +
> +  goDeps = ./deps.nix;

The deps appear to be vendored in the tarball fetched by `fetchFromGitHub`. Can you check if `goDeps` are really necessary?
