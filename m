From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] du-dust: 0.4.4 -> 0.5.0
Date: Mon, 02 Mar 2020 00:55:07 +0000
Message-ID: <80583.rc386160184@nixpkgs.nixlore.dev>
In-Reply-To: <80583.rc381676844@nixpkgs.nixlore.dev>
References: <80583@nixpkgs.nixlore.dev> <80583.rc381676844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80583#discussion_r386160184
X-GitHub-Login: marsam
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

Thanks, the detail about `extraPostFetch` is good to know
