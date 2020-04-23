From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Thu, 23 Apr 2020 16:10:32 +0000
Message-ID: <75527.rc413930236@nixpkgs.nixlore.dev>
In-Reply-To: <75527.patch.9a8454a7a9e1@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev> <75527.patch.9a8454a7a9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#discussion_r413930236
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hasura/graphql-engine.nix b/pkgs/servers/hasura/graphql-engine.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pname = "graphql-engine";
> +  version = "1.0.0";
> +  src = fetchgit {
> +    url = "https://github.com/hasura/graphql-engine.git";
> +    sha256 = "0v5fs4ma2vxs1bygp45j62jg68bk4skvnf8g9j81b6jydda18lzs";
> +    rev = "ad07c06e5037f0deb83a2d3ccf1703df6cad1d35";
> +    fetchSubmodules = true;
> +  };

```suggestion
mkDerivation rec {
  pname = "graphql-engine";
  version = "1.1.1";
  src = fetchgit {
    url = "https://github.com/hasura/graphql-engine.git";
    sha256 = "0v5fs4ma2vxs1bygp45j62jg68bk4skvnf8g9j81b6jydda18lzs";
    rev = "v${version}";
    fetchSubmodules = true;
  };
```

The wrong version is referenced here, I would also suggest to reference the tag so they can't differ.
