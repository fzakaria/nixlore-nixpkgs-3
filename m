From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkfan: 0.9.3 -> 1.0.1
Date: Sun, 17 Feb 2019 03:59:36 +0000
Message-ID: <55895.rc257487190@nixpkgs.nixlore.dev>
In-Reply-To: <55895.patch.03e3e199b2ea@nixpkgs.nixlore.dev>
References: <55895@nixpkgs.nixlore.dev> <55895.patch.03e3e199b2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55895#discussion_r257487190
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thinkfan/default.nix b/pkgs/tools/system/thinkfan/default.nix
> @@ -1,15 +1,25 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/thinkfan/thinkfan-${version}.tar.gz";
> -    sha256 = "0nz4c48f0i0dljpk5y33c188dnnwg8gz82s4grfl8l64jr4n675n";
> +  src = fetchFromGitHub {
> +    owner = "vmatare";
> +    repo = "thinkfan";
> +    rev = "${version}";

```suggestion
    rev = version;
```
