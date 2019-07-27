From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Sat, 27 Jul 2019 11:10:33 +0000
Message-ID: <64669.rc307962193@nixpkgs.nixlore.dev>
In-Reply-To: <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.patch.bc22c2e07f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r307962193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sortmerna";
> +  version = "3.0.3";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "biocore";
> +    rev = version;

```suggestion
    rev = "v${version}";
```

I'm seeing tags formatted in this way
* https://github.com/biocore/sortmerna/tree/v3.0.3
