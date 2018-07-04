From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libvmi: init at 0.12
Date: Wed, 04 Jul 2018 02:01:43 +0000
Message-ID: <42683.rc199991936@nixpkgs.nixlore.dev>
In-Reply-To: <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev> <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683#discussion_r199991936
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "libvmi";
> +    repo = "libvmi";
> +    rev = "v${version}";
> +    sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
> +  };
> +
> +  buildInputs = [ glib which libvirt json_c ] ++ (optional xenSupport xen);

`which` is not needed.
