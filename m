From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charliecloud: init at 0.9.8
Date: Wed, 03 Apr 2019 16:31:14 +0000
Message-ID: <58936.rc271828926@nixpkgs.nixlore.dev>
In-Reply-To: <58936.patch.8a298f8d5a10@nixpkgs.nixlore.dev>
References: <58936@nixpkgs.nixlore.dev> <58936.patch.8a298f8d5a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58936#discussion_r271828926
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1w1wy4sj9zqfysrpf04shhppcf5ap4rp7i3ja81sv2fm27k4m9nl";
> +  };
> +
> +  buildInputs = [ python ];
> +
> +  preConfigure = ''
> +    substituteInPlace Makefile --replace '/bin/bash' '${bash}/bin/bash'

```suggestion
    substituteInPlace Makefile --replace '/bin/bash' '${stdenv.shell}'
```
