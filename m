From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: init at 1.0.10
Date: Sun, 02 Apr 2017 00:34:51 +0000
Message-ID: <24547.rc109297310@nixpkgs.nixlore.dev>
In-Reply-To: <24547.patch.d2f3739c660f@nixpkgs.nixlore.dev>
References: <24547@nixpkgs.nixlore.dev> <24547.patch.d2f3739c660f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24547#discussion_r109297310
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/glyr/default.nix b/pkgs/tools/audio/glyr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sahib";
> +    repo = "glyr";
> +    rev = "${version}";
> +    sha256 = "1miwbqzkhg0v3zysrwh60pj9sv6ci4lzq2vq2hhc6pc6hdyh8xyr";
> +  };
> +
> +  buildInputs = [ cmake pkgconfig sqlite glib curl ];

cmake pkgconfig belongs in nativeBuildInputs
