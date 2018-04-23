From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 14:04:49 +0000
Message-ID: <39336.rc183406576@nixpkgs.nixlore.dev>
In-Reply-To: <39336.rc183365750@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev> <39336.rc183365750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#discussion_r183406576
X-GitHub-Login: infinisil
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

`buildInputs` chooses dev outputs automatically: https://github.com/NixOS/nixpkgs/blob/7c3dc2f53fc837be79426f11c9133f73d15a05c4/pkgs/stdenv/generic/make-derivation.nix#L87
