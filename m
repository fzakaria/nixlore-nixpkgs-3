From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Fri, 21 Feb 2020 13:51:20 +0000
Message-ID: <77362.rc382590734@nixpkgs.nixlore.dev>
In-Reply-To: <77362.r362620808@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev> <77362.r362620808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#discussion_r382590734
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/imag/default.nix b/pkgs/applications/office/imag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "matthiasbeyer";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1rkl4n3x2dk9x7705zsqjlxh92w7k6jkc27zqf18pwfl3fzz8f8p";
> +  };
> +
> +  buildInputs = [ openssl pkg-config ]

`pkg-config` is a build-time dependency:

```diff
-  buildInputs = [ openssl pkg-config ]
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ]
```

https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies
