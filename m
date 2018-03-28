From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Wed, 28 Mar 2018 15:55:40 +0000
Message-ID: <36978.rc177800048@nixpkgs.nixlore.dev>
In-Reply-To: <36978.patch.f7fe3f51840d@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev> <36978.patch.f7fe3f51840d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#discussion_r177800048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/selinux-sandbox/default.nix b/pkgs/os-specific/linux/selinux-sandbox/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  propagatedBuildInputs = [ pygobject3 selinux-python ];
> +
> +  postPatch = ''
> +    # Fix setuid install
> +    substituteInPlace Makefile --replace "-m 4755" "-m 755"
> +    substituteInPlace sandboxX.sh \
> +      --replace "#!/bin/sh" "#!${bash}/bin/sh" \
> +      --replace "/usr/share/sandbox/start" "${placeholder "out"}/share/sandbox/start" \

This doesn't work for Nix 1.11 users, please correct this as seen in https://github.com/NixOS/nixpkgs/pull/37860
