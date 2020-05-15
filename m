From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Fri, 15 May 2020 21:36:23 +0000
Message-ID: <87887.rc426058136@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r412982162@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r412982162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426058136
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ cmake  ];
> +  buildInputs = [ cryptopp qtbase ];
> +  depsBuildBuild = [ pkg-config  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "magiruuvelvet";
> +    repo = "OTPGen";
> +    rev = "97c7aabfe618c174da5b2ab3bf62e828e3d1798f";

please fetch a release tag and any necessary follow-up commits as patches via fetchpatch, e.g.

in this case
https://github.com/magiruuvelvet/OTPGen/commit/24f37140025e52870fb6053e1115be2e80510aa1.patch
https://github.com/magiruuvelvet/OTPGen/commit/97c7aabfe618c174da5b2ab3bf62e828e3d1798f.patch
