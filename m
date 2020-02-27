From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: move from python-module to application
Date: Thu, 27 Feb 2020 16:19:49 +0000
Message-ID: <81192.rc385215888@nixpkgs.nixlore.dev>
In-Reply-To: <81192.rc385209375@nixpkgs.nixlore.dev>
References: <81192@nixpkgs.nixlore.dev> <81192.rc385209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81192#discussion_r385215888
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/glances/default.nix b/pkgs/tools/system/glances/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "15yz8sbw3k3n0729g2zcwsxc5iyhkyrhqza6fnipxxpsskwgqbwp";
> +  };
> +
> +  # fix unitest.py
> +  patches = [
> +    ( fetchpatch {

correct, oddly enough, this patch was made the same day as the last version. So I'm not sure if he forgot to include it in the release. Either way, it should be dropped next release, I'll make a note of it
