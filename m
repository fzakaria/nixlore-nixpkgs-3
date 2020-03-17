From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Tue, 17 Mar 2020 01:37:57 +0000
Message-ID: <82699.rc393398679@nixpkgs.nixlore.dev>
In-Reply-To: <82699.rc393377766@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.rc393377766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r393398679
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/default.nix b/pkgs/tools/networking/network-manager/libnma/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "1.8.28";
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "09mp6k0hfam1vyyv9kcd8j4gb2r58i05ipx2nswb58ris599bxja";
> +  };
> +
> +  mesonFlags = [

Right, wasn't aware of a semi standard for ordering (apart from generally following the phase flow) :+1:
