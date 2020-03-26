From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20190129-beta -> 2020.03
Date: Thu, 26 Mar 2020 01:39:25 +0000
Message-ID: <83302.rc398269092@nixpkgs.nixlore.dev>
In-Reply-To: <83302.patch.f1e4b3aefb37@nixpkgs.nixlore.dev>
References: <83302@nixpkgs.nixlore.dev> <83302.patch.f1e4b3aefb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83302#discussion_r398269092
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -7,112 +7,26 @@
> [...]
> -    url = "https://aur.archlinux.org/cgit/aur.git/plain/import_bundle_out.patch?h=meshlab-git&id=f7250ea818470f07dc9b86726407091d39c0be6f";
> -    sha256 = "1g6nli15i3fjd6jsgkxvb33kzbcv67xjkc3jv9r51lrwlm1ifzxi";
> +  src = fetchFromGitHub {
> +    owner = "cnr-isti-vclab";
> +    repo = "meshlab";
> +    rev = "f3568e75c9aed6da8bb105a1c8ac7ebbe00e4536";
> +    sha256 = "17g9icgy1w67afxiljzxk94dyhj4f336gjxn0bhppd58xfqh8w4g";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true; # for vcglib
```
