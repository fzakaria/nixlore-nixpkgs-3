From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Thu, 05 Mar 2020 19:42:18 +0000
Message-ID: <81835.rc388520807@nixpkgs.nixlore.dev>
In-Reply-To: <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r388520807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  name = "r8125-${kernel.version}-${version}";

```suggestion
  pname = "r8125";
```

we should probably follow what's already established:
https://repology.org/project/r8125/versions
