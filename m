From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 04:42:18 +0000
Message-ID: <70692.rc332333620@nixpkgs.nixlore.dev>
In-Reply-To: <70692.patch.be35a5a852cb@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev> <70692.patch.be35a5a852cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692#discussion_r332333620
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.3.15";
> +
> +  src = fetchurl {
> +    url="https://github.com/Netflix/vmaf/archive/v1.3.15.tar.gz";
> +    sha256="13ajbcidngjvgl0rr7l0mb43h651p5pqj3d1linrfk9c222b9fs3";
> +  };
> +
> +  buildInputs = [ autoconf automake intltool libtool pkgconfig ];

if they are just needed for the build, then they should be nativeBuildInputs. buildInputs is usually for package that you need to link against for runtime.
```suggestion
  nativeBuildInputs = [ autoconf automake intltool libtool pkgconfig ];
```
