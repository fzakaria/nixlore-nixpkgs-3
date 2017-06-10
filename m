From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vagrant_libvirt: init at 1.9.5
Date: Sat, 10 Jun 2017 13:11:24 +0000
Message-ID: <26202.rc121257079@nixpkgs.nixlore.dev>
In-Reply-To: <26202.patch.ee4041496423@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev> <26202.patch.ee4041496423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202#discussion_r121257079
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant_libvirt/default.nix b/pkgs/development/tools/vagrant_libvirt/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "vagrant-${version}";
> +  version = "1.9.5";
> +  src = fetchurl {
> +    url = "https://github.com/mitchellh/vagrant/archive/v${version}.tar.gz";
> +    sha256 = "0ancxh93ziyjak1wvjnbg2x7jv1brgbd4pxyi51zkdj867g8xsv9";
> +  };

is it not possible to extend vagrant instead of packaging it again?
