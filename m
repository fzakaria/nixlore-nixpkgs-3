From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdmfec: init at 1.0
Date: Sat, 19 Jan 2019 21:46:49 +0000
Message-ID: <54342.rc249258442@nixpkgs.nixlore.dev>
In-Reply-To: <54342.patch.d5fca98fcd4b@nixpkgs.nixlore.dev>
References: <54342@nixpkgs.nixlore.dev> <54342.patch.d5fca98fcd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54342#discussion_r249258442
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

Why not `http://members.tripod.com/professor_tom/archives/${name}.tgz`?
You can have both, if you want:
```
fetchurl {
  urls = [
    "http://members.tripod.com/professor_tom/archives/vdmfec-1.0.tgz"
    "http://cdn-fastly.deb.debian.org/debian/pool/main/v/vdmfec/vdmfec_1.0.orig.tar.gz"
  ];
  # ...
}
