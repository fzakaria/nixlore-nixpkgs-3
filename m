From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] du-dust: 0.4.4 -> 0.5.0
Date: Thu, 20 Feb 2020 02:21:57 +0000
Message-ID: <80583.rc381676844@nixpkgs.nixlore.dev>
In-Reply-To: <80583.patch.1d0ea761cf3d@nixpkgs.nixlore.dev>
References: <80583@nixpkgs.nixlore.dev> <80583.patch.1d0ea761cf3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80583#discussion_r381676844
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dust/default.nix b/pkgs/tools/misc/dust/default.nix
> @@ -2,19 +2,21 @@
> [...]
>      repo = "dust";
>      rev = "v${version}";
> -    sha256 = "1qbh9vgdh0xmh4c78fm0rd1sgb01n656p3cr4my7ymsy81ypx9y7";
> +    sha256 = "1csv1wiag4rdjxsggsxvi4q1krbg9153pl6aaq1cpfh32x4l12lv";
> +    # Remove unicode file names which leads to different checksums on HFS+
> +    # vs. other filesystems because of unicode normalisation.
> +    extraPostFetch = ''
> +      rm -r $out/src/test_dir3/

```suggestion
      rm -rf $out/src/test_dir3/
```
Unfortunately the `extraPostFetch` has the property of running twice when round-tripped through a hashed-mirror.

In more elaborate detail: the hash `1csv1wiag4rdjxsggsxvi4q1krbg9153pl6aaq1cpfh32x4l12lv` here is computed over the result of the cleaned git clone with the post fetch run, which means it's a hash that doesn't depend this test_dir3, as you desire; however, if nix finds something in a hashed mirror at has `1csv1wiag4rdjxsggsxvi4q1krbg9153pl6aaq1cpfh32x4l12lv`, it will download it and then *still* run the `extraPostFetch`, because it's a post fetch hook that ought to be run after fetching, of course.  That's not a problem if the `extraPostFetch` is idempotent, which we can do by adding the `-f` flag.
