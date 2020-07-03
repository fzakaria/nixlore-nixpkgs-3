From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-heatmap: init at v8; incl. python.pkgs.btrfs
Date: Fri, 03 Jul 2020 21:09:56 +0000
Message-ID: <86861.rc449704263@nixpkgs.nixlore.dev>
In-Reply-To: <86861.patch.b75f75cd5b68@nixpkgs.nixlore.dev>
References: <86861@nixpkgs.nixlore.dev> <86861.patch.b75f75cd5b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86861#discussion_r449704263
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1w92sj47wy53ygz725xr613k32pk5khi0g9lrpp6img871241hrx";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Python 3 module to inspect btrfs filesystems";

"Python 3 module" is redundant here.
```suggestion
    description = "Inspect btrfs filesystems";
```
