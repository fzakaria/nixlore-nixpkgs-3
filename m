From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: init at 2018-04-07
Date: Sat, 12 May 2018 18:44:41 +0000
Message-ID: <40217.rc187780194@nixpkgs.nixlore.dev>
In-Reply-To: <40217.patch.5363414236bc@nixpkgs.nixlore.dev>
References: <40217@nixpkgs.nixlore.dev> <40217.patch.5363414236bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40217#discussion_r187780194
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/compsize/default.nix b/pkgs/os-specific/linux/compsize/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kilobyte";
> +    repo = "compsize";
> +    rev = "903f772e37fc0ac6d6cf94ddbc98c691763c1e62";
> +    sha256 = "0jps8n0xsdh4mcww5q29rzysbv50iq6rmihxrf99lzgrw0sw5m7k";
> +  };
> +
> +  nativeBuildInputs = [ btrfs-progs ];

This should be `buildInputs` (not `nativeBuildInputs`): the actual btrfs tools don't need to run on the machine where you build this but the build includes some btrfs headers for the target platform. Doesn't make a difference unless you're cross-building but let's get this right anyway. 

The distinction is rather subtle, see https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies.
Simple rule of thumb: if it needs to _run_ during the build process, put it in `nativeBuildInputs`.
