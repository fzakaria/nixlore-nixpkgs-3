From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 09:40:40 +0000
Message-ID: <72862.rc342997547@nixpkgs.nixlore.dev>
In-Reply-To: <72862.patch.99b8cc475952@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev> <72862.patch.99b8cc475952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#discussion_r342997547
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
> @@ -1,41 +1,44 @@
> [...]
> +let
> +  ndpi = fetchurl {
> +    url = "https://github.com/ntop/nDPI/archive/2.6.tar.gz";
> +    sha256 = "07prvgdbs09kyq83s5n8j0mdqrc7jwl0acr0k43ihnrq824vdpzg";
> +  };
> +in stdenv.mkDerivation rec {
> +  version = "3.8";
> +  name = "ntopng-${version}";

```suggestion
  pname = "ntopng";
```

`name` will be defined automatically
