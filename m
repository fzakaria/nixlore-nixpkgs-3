From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] hmetis package
Date: Thu, 28 Jun 2018 22:00:35 +0000
Message-ID: <42745.rc198999932@nixpkgs.nixlore.dev>
In-Reply-To: <42745.patch.f5a1cd535ee0@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev> <42745.patch.f5a1cd535ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745#discussion_r198999932
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ patchelf ];
> +
> +  hmetissrc = fetchurl {
> +    url = "http://glaros.dtc.umn.edu/gkhome/fetch/sw/hmetis/hmetis-${version}-linux.tar.gz";
> +    sha256 = "e835a098c046e9c26cecb8addfea4d18ff25214e49585ffd87038e72819be7e1";
> +  };
> +  src = [ hmetissrc ];

Use `src = fetchurl { ... ` directly
