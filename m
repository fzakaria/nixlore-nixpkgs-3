From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Wed, 21 Sep 2016 17:59:23 +0000
Message-ID: <18774.rc79894674@nixpkgs.nixlore.dev>
In-Reply-To: <18774.rc79554738@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.rc79554738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79894674
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
> @@ -1,13 +1,22 @@
> [...]
> -  name = "xsel-1.2.0";
> -  src = fetchurl {
> -    url = http://www.vergenet.net/~conrad/software/xsel/download/xsel-1.2.0.tar.gz;
> -    sha256 = "070lbcpw77j143jrbkh0y1v10ppn1jwmjf92800w7x42vh4cw9xr";
> +stdenv.mkDerivation rec {
> +  name = "xsel-${version}";
> +
> +  version = "git-2016-09-02";

Ah, good point; I was just following the precedent I've seen elsewhere:

```
~/src/nixpkgs (nixos) λ ag 'git-\d\d\d\d-\d\d-\d\d' | wc -l
59

~/src/nixpkgs (nixos) λ ag '\d\d\d\d-\d\d-\d\d-git' | wc -l
2
```
