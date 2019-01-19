From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdmfec: init at 1.0
Date: Sat, 19 Jan 2019 21:59:59 +0000
Message-ID: <54342.rc249258801@nixpkgs.nixlore.dev>
In-Reply-To: <54342.rc249258434@nixpkgs.nixlore.dev>
References: <54342@nixpkgs.nixlore.dev> <54342.rc249258434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54342#discussion_r249258801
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

Oh, right. You can do
```nix
stdenv.mkDerivation rec {
  pname = "vdmfec";
  version = "1.0";

  src = fetchurl {
    bla = "http://example.com/${pname}_${version}.tgz";
  };
}
```
