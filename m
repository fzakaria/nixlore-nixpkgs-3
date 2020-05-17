From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 14:00:03 +0000
Message-ID: <87887.rc426264959@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426255925@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426255925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426264959
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "magiruuvelvet";
> +    repo = "OTPGen";
> +    rev = "v${version}";
> +    sha256 = "19nyr3gmfxak0zdzibs1pjcdaxyy8x7jvrhgi3bsg9jbgf1m6xsr";
> +  };
> +
> +  patches = [ ./core-cmake-cxx.patch ./cmakelists.patch ];

Fixed here : https://github.com/NixOS/nixpkgs/pull/87887/commits/9228a2d6e7c562348bebfbb24983a20a0f9b1809, removed unnecessary patches, commented in default.nix.
