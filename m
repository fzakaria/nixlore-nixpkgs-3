From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: init at 0.2.2
Date: Fri, 10 Jan 2020 15:28:06 +0000
Message-ID: <74780.rc365288043@nixpkgs.nixlore.dev>
In-Reply-To: <74780.patch.865fc6c97b24@nixpkgs.nixlore.dev>
References: <74780@nixpkgs.nixlore.dev> <74780.patch.865fc6c97b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74780#discussion_r365288043
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fido2luks/default.nix b/pkgs/tools/security/fido2luks/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, cryptsetup
> +, pkgconfig
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "fido2luks-${version}";

```suggestion
  pname = "fido2luks";
```
