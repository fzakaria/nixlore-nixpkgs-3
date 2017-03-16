From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: init at 0.5.0
Date: Thu, 16 Mar 2017 10:24:46 +0000
Message-ID: <23942.rc106382230@nixpkgs.nixlore.dev>
In-Reply-To: <23942.patch.2a65628826d2@nixpkgs.nixlore.dev>
References: <23942@nixpkgs.nixlore.dev> <23942.patch.2a65628826d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23942#discussion_r106382230
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "restic";
> +    repo = "restic";
> +    rev = "v${version}";
> +    sha256 = "0dj6zg4b00pwgs6nj7w5s0jxm6cfavd9kdcq0z4spypwdf211cgl";
> +  };
> +
> +  buildPhase = ''

Did you tried to build it without default `buildPhase`/`installPhase`? It doesn't look like it needs custom ones.
