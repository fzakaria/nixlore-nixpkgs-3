From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:19:25 +0000
Message-ID: <85542.rc410871034@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410871034
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,133 @@
> [...]
> +  rustcVersion = "1.29.0";
> +in
> +
> +stdenv.mkDerivation {
> +  name = "mrustc-bootstrap";
> +  version = "${mrustcVersion}_${rustcVersion}";
> +
> +  src = fetchGit {

use `fetchFromGitHub` instead:

```
src = fetchFromGitHub {
  owner = "thepowersgang";
  repo = "mrustc";
  rev = mrustcTag;
  sha256 = "xxx";
};
```
