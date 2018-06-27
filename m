From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pHash: init at 0.9.4
Date: Wed, 27 Jun 2018 06:51:06 +0000
Message-ID: <42546.rc198383245@nixpkgs.nixlore.dev>
In-Reply-To: <42546.patch.1209d9a619c0@nixpkgs.nixlore.dev>
References: <42546@nixpkgs.nixlore.dev> <42546.patch.1209d9a619c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42546#discussion_r198383245
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phash/default.nix b/pkgs/development/libraries/phash/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "clearscene";
> +    repo = "pHash";
> +    rev = "0.9.4";
> +    sha256 = "0y4gknfkns5sssfaj0snyx29752my20xmxajg6xggijx0myabbv0";
> +  };
> +
> +  meta = {

style nit: common pattern is to do:
```
meta = with stdenv.lib; { }
```
so you don't have to fully qualify everything in the meta
