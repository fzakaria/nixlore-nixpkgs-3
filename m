From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtags: 2.16 -> 2.33
Date: Mon, 09 Sep 2019 13:04:36 +0000
Message-ID: <68234.rc322230070@nixpkgs.nixlore.dev>
In-Reply-To: <68234.patch.4620c949ad14@nixpkgs.nixlore.dev>
References: <68234@nixpkgs.nixlore.dev> <68234.patch.4620c949ad14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68234#discussion_r322230070
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rtags/default.nix b/pkgs/development/tools/rtags/default.nix
> @@ -1,37 +1,42 @@
> [...]
> -  version = "2.16";
> +  version = "2.33";
> +
> +  src = fetchFromGitHub {
> +    owner = "andersbakken";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "10x3zad1sr1ggg66x0rxbn0bb6dvqgj4wc31qgqghwc0ny4by1j2";

It appears we are getting a hash mismatch on darwin
```
  wanted: sha256:10x3zad1sr1ggg66x0rxbn0bb6dvqgj4wc31qgqghwc0ny4by1j2
  got:    sha256:0xsds7xia2dwcf2v9cac7wfbvx6p0h0c0yl7w6ha3pfddwawabsc
```

The fetcher we're actually using in `fetchFromGitHub` is `fetchgit` because of the submodules.
I believe this is because normalization the darwin filesystem does to certain files, if we used an archive and got the hash without unpacking this wouldn't be an issue.

Perhaps we can do
```
if stdenv.isDarwin then "0xsds7xia2dwcf2v9cac7wfbvx6p0h0c0yl7w6ha3pfddwawabsc"
else "10x3zad1sr1ggg66x0rxbn0bb6dvqgj4wc31qgqghwc0ny4by1j2"
```

and add a comment. Updating this will be slightly more difficult though.
