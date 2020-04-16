From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 12:45:25 +0000
Message-ID: <76653.rc409526178@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r409526178
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-prelude/default.nix b/pkgs/development/libraries/agda/agda-prelude/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +{ stdenv, mkDerivation, fetchFromGitHub }:
>  
> -agda.mkDerivation (self: rec {
> -  version = "eacc961c2c312b7443109a7872f99d55557df317";
> -  name = "agda-prelude-${version}";
> +mkDerivation rec {
> +  version = "compat-2.6.0";
> +  pname = "agda-prelude";

```suggestion
  pname = "prelude";
```

(And rename the folder accordingly)
