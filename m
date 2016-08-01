From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Mon, 01 Aug 2016 11:03:38 +0000
Message-ID: <16752.c236551791@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-236551791
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor The "matches no derivations" error only appears after putting in the override. It seems you can't override `idea.android-studio` "in one go". This works:

```
idea = pkgs.idea // {
  android-studio = pkgs.idea.android-studio.override {
    jdk = pkgs.oraclejdk8;
  };
};
```

Or at least, that lets me install the package by name. However, the override doesn't have any effect, as the package still uses openjdk:

```
$ cat /home/phunehehe/.nix-profile/bin/android-studio
#!/nix/store/b4xk5zs6w92xnzg851idlh2380401id1-bash-4.3-p42/bin/bash
/nix/store/5dbwf8n7scacdf1c0ky9a7ab32wr629f-android-studio-fhs-env/bin/android-studio-fhs-env /nix/store/5j2dsiip7ilm9qmz916dykgrxpklf9yq-android-studio/bin/studio.sh
$ cat /nix/store/5j2dsiip7ilm9qmz916dykgrxpklf9yq-android-studio/bin/studio.sh 
#! /nix/store/b4xk5zs6w92xnzg851idlh2380401id1-bash-4.3-p42/bin/bash -e
export PATH="/nix/store/038z6c3idjsy5a4gkqb70s1vml7ydylw-coreutils-8.25/bin:/nix/store/izh9gsfvi765hi89b0mwnfd58l4xgxd7-findutils-4.6.0/bin:/nix/store/8nm7vp5zw2lq3y2bvmq4yjnn2qgcm9rq-gnugrep-2.25/bin:/nix/store/65hj6acl9a4zm1ql5adnmv7hnhh8gdjv-openjdk-8u102b04/bin:/nix/store/jjcmjxni6fnfygczgb6nw0w3jfsfjr4g-which-2.21/bin:/nix/store/pgfnwxr4ky923p82qyjf8mf8mr7m3hvs-gnutar-1.29/bin:/nix/store/5nqba8ajfa3q91nvkyz7ddvvdyv8n7vq-gzip-1.8/bin:/nix/store/1r19dywf6nhyhjkgzd9i5kfqz8xn841a-git-2.9.1/bin"
export LD_LIBRARY_PATH="/nix/store/254i6ng5nq7gkjqrc5jjdx9pvzcgqvws-gcc-5.4.0-lib/lib:/nix/store/c605hb43sxsg1jydvkbgz8z305wzbfkl-gcc-5.4.0-lib/lib:/nix/store/h9bp147x3xll1fvsnnh0rcc68bcqg67k-zlib-1.2.8/lib:/nix/store/n9yf8mvb8qvbgwzr3zz1yjahfagdbfgi-libXrandr-1.5.0/lib"
exec -a "$0" /nix/store/5j2dsiip7ilm9qmz916dykgrxpklf9yq-android-studio/bin/.studio.sh-wrapped "${extraFlagsArray[@]}" "$@"
```
