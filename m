From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steem: init at 0.20.6
Date: Wed, 08 Jan 2020 00:57:43 +0000
Message-ID: <51197.rc364022823@nixpkgs.nixlore.dev>
In-Reply-To: <51197.patch.344aa57a13ea@nixpkgs.nixlore.dev>
References: <51197@nixpkgs.nixlore.dev> <51197.patch.344aa57a13ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51197#discussion_r364022823
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/steem/default.nix b/pkgs/applications/altcoins/steem/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  revDate = "Wed Oct 24 10:51:32 2018";
> +  sha256 = "1ylhp74myxy2ixlxrj8pfm0vfby15hzzr85ymwmlc0vba4si6in0";
> +  fcRev = "EmbeddedInSteemRepo";
> +  fcRevDate = revDate;
> +
> +  pythonJinja = python3.withPackages (pypkgs: [pypkgs.jinja2]);
> +
> +in stdenv.mkDerivation {

```suggestion
in stdenv.mkDerivation rec {
```

so you can self reference `version` within the attr set.
