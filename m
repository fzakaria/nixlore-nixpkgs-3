From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 03:03:07 +0000
Message-ID: <84004.rc402025720@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.4e1e8f916389@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.4e1e8f916389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402025720
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  inherit name;
> +
> +  src = fetchurl {
> +    url = "https://notabug.org/${pname}/${pname}/archive/v${version}.tar.gz";
> +    sha256 = "1s9gmj72vszn999c82vnq0vic7ly4wcg8lz1qcfmhgk9pihcs0bm";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook libtool pkgconfig texinfo ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ];
```
