From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 12 Aug 2025 13:15:28 +0000
Message-ID: <371092.rc2269811787@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2269811787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250812131528.PuEHQLnp5b0DJ5xz1tx_BU5QRdFVqvffcjkXIIAEvWg@z>

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +stdenvNoLibc.mkDerivation {
> +  pname = "mlibc";
> +  version = "6.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "managarm";
> +    repo = "mlibc";
> +    rev = "f5f6bae6668a8db658563ba7ef6a95cecc2d758d";

```suggestion
    tag = "v${version}";
```
