From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 02:57:08 +0000
Message-ID: <84004.rc402024190@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.4e1e8f916389@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.4e1e8f916389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402024190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +let
> +  name = "${pname}-${version}";
> +  pname = "guile-sqlite3";
> +  version = "0.1.0";
> +in stdenv.mkDerivation {
> +  inherit name;

```suggestion
stdenv.mkDerivation rec {
  pname = "guile-sqlite3";
  version = "0.1.0";
```
