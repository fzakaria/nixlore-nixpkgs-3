From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 13:37:24 +0000
Message-ID: <39336.rc183396884@nixpkgs.nixlore.dev>
In-Reply-To: <39336.rc183365750@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev> <39336.rc183365750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#discussion_r183396884
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -1,59 +1,68 @@
> [...]
> -
> -    lvm2 libgcrypt libarchive libgpgerror libuuid iptables.dev apt dpkg
> -    lzma lz4 bzip2 rpm beecrypt augeas libxml2 sleuthkit
> -    yara lldpd google-gflags thrift boost
> -    cpp-netlib glog gbenchmark snappy openssl linenoise-ng
> -    file doxygen devicemapper cryptsetup
> -    gtest sqlite
> +    }).dev

`.dev` is the output of the derivation which contains the development headers. Just search with `rg "\.dev"` the `nixpkgs` repo and you'll see that this is needed sometimes (Obviously the `aws-sdk` doesn't provide the headers in `out`)
