From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 02 Oct 2018 17:18:04 +0000
Message-ID: <46753.rc222038547@nixpkgs.nixlore.dev>
In-Reply-To: <46753.rc221816624@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.rc221816624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r222038547
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "parallaxinc";
> +    repo = "OpenSpin";
> +    rev = "f3a587ed3e4f6a50b3c8d2022bbec5676afecedb";
> +    sha256 = "1knkbzdanb60cwp7mggymkhd0167lh2sb1c00d1vhw7s0s1rj96n";
> +  };
> +
> +  installPhase = ''

I'm not comfortable in doing that.  They already have their own CI integration that cross-compiles it to multiple platforms.  Their CI system then pulls the artifacts out for packaging for end-users.

I don't feel comfortable suggesting that change upstream.
