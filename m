From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Fri, 16 Feb 2018 05:52:57 +0000
Message-ID: <34956.rc168680175@nixpkgs.nixlore.dev>
In-Reply-To: <34956.rc168603769@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev> <34956.rc168603769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#discussion_r168680175
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/caffe2/default.nix b/pkgs/development/libraries/science/math/caffe2/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    ++ lib.optional useLeveldb leveldb
> +    ++ lib.optional useLmdb lmdb
> +    ++ lib.optional useRocksdb rocksdb
> +    ++ lib.optional useZeromq zeromq
> +  ;
> +  propagatedBuildInputs = [ numpy future six python-protobuf pydot ];
> +
> +  patches = if stdenv.cc.isClang then [ ./update_clang_cvtsh_bugfix.patch ] else [ ];

I should have noticed that, thanks.
