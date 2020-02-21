From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Fri, 21 Feb 2020 13:49:54 +0000
Message-ID: <77362.rc382590056@nixpkgs.nixlore.dev>
In-Reply-To: <77362.r362620808@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev> <77362.r362620808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#discussion_r382590056
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/imag/default.nix b/pkgs/applications/office/imag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "matthiasbeyer";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1rkl4n3x2dk9x7705zsqjlxh92w7k6jkc27zqf18pwfl3fzz8f8p";
> +  };
> +
> +  buildInputs = [ openssl pkg-config ]
> +      ++ lib.optional stdenv.isDarwin Security;

```suggestion
    ++ lib.optional stdenv.isDarwin Security;
```
