From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sat, 16 May 2020 20:48:10 +0000
Message-ID: <87887.rc426189962@nixpkgs.nixlore.dev>
In-Reply-To: <87887@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426189962
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ cmake  ];
> +  buildInputs = [ cryptopp qtbase ];
> +  depsBuildBuild = [ pkg-config  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "magiruuvelvet";
> +    repo = "OTPGen";
> +    rev = "v0.9.3";

Replace `stdenv.mkDerivation {` with `stdenv.mkDerivation rec {` and you can use:

```suggestion
    rev = "v${version}";
```
