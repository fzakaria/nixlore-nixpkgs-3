From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Sun, 08 Sep 2019 12:28:57 +0000
Message-ID: <68263.rc322007391@nixpkgs.nixlore.dev>
In-Reply-To: <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.patch.b973a8e0d019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r322007391
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "micronaut-${version}";
> +  version = "1.2.1";
> +  src = fetchzip {
> +    url = "https://github.com/micronaut-projects/micronaut-core/releases/download/v1.2.1/micronaut-1.2.1.zip";
> +    sha256 = "0lfl2hfakpdcfii3a3jr6kws731jamy4fb3dmlnj5ydk0zbnmk6r";
> +  };
> +  nativeBuildInputs = [makeWrapper];

```suggestion

  nativeBuildInputs = [ makeWrapper ];
```
