From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Fri, 23 Nov 2018 23:08:27 +0000
Message-ID: <50911.rc236025367@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r236025367
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchurl {
> +    url = "https://tel.red/repos/archlinux/sky-archlinux-${version_major + "-" + version_minor}-x86_64.pkg.tar.xz";
> +    sha256 = "1423d4c091faa56fcda5ccf53c87a151a8fe7f1cc8cda748c4198cb51f7b7143";
> +  };
> +  buildInputs = [ 
> +    stdenv
> +    file
> +    gcc-unwrapped

`gcc-unwrapped` is needed at runtime?
