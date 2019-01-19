From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdmfec: init at 1.0
Date: Sat, 19 Jan 2019 22:04:14 +0000
Message-ID: <54342.rc249258907@nixpkgs.nixlore.dev>
In-Reply-To: <54342.rc249258442@nixpkgs.nixlore.dev>
References: <54342@nixpkgs.nixlore.dev> <54342.rc249258442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54342#discussion_r249258907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vdmfec/default.nix b/pkgs/applications/backup/vdmfec/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vdmfec_${version}";
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = "http://deb.debian.org/debian/pool/main/v/vdmfec/${name}.orig.tar.gz";

Actually, this won't work, tarballs are different:
```
# nix-prefetch-url "http://cdn-fastly.deb.debian.org/debian/pool/main/v/vdmfec/vdmfec_1.0.orig.tar.gz"
path is '/nix/store/970nhjvk0hzsahy5avgc1l48bqslq32p-vdmfec_1.0.orig.tar.gz'
1phb1qax5adkcdiy4q18814yc86ayfsm6318arlcxdd2g2rnsjz4
# nix-prefetch-url "http://members.tripod.com/professor_tom/archives/vdmfec-1.0.tgz"
path is '/nix/store/miqr6a3zwv477h25d945xfy107qn336a-vdmfec-1.0.tgz'
0i7q4ylx2xmzzq778anpkj4nqir5gf573n1lbpxnbc10ymsjq2rm
```
We need to pick one.
