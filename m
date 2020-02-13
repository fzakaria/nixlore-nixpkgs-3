From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbtools: 0.7.2 -> 1.0.2
Date: Thu, 13 Feb 2020 09:12:56 +0000
Message-ID: <79338.rc378733154@nixpkgs.nixlore.dev>
In-Reply-To: <79338.patch.9ff911614c8e@nixpkgs.nixlore.dev>
References: <79338@nixpkgs.nixlore.dev> <79338.patch.9ff911614c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79338#discussion_r378733154
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
> @@ -1,26 +1,29 @@
> [...]
> +  version = "1.0.2";
> +
> +  disabled = !isPy3k;
>  
>    src = fetchurl {
> -    url = "http://downloads.reviewboard.org/releases/RBTools/0.7/RBTools-0.7.2.tar.gz";
> -    sha256 = "1ng8l8cx81cz23ls7fq9wz4ijs0zbbaqh4kj0mj6plzcqcf8na4i";
> +    url = "https://downloads.reviewboard.org/releases/RBTools/1.0/RBTools-${version}.tar.gz";

```suggestion
    url = "https://downloads.reviewboard.org/releases/RBTools/#{stdenv.lib.versions.majorMinor version}/RBTools-${version}.tar.gz";
```
