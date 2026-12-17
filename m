From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandlock: init at 0.9.3
Date: Thu, 17 Dec 2026 17:07:23 +0000
Message-ID: <603441.rc4965996138@nixpkgs.nixlore.dev>
In-Reply-To: <603441.patch.d12205a49605@nixpkgs.nixlore.dev>
References: <603441@nixpkgs.nixlore.dev> <603441.patch.d12205a49605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603441#discussion_r4965996138
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217170723.Qr6oZAFRnoIV6Z0RY-AXM0WJmKviiUK4y9qkln3MC7k@z>

> diff --git a/pkgs/by-name/sa/sandlock/package.nix b/pkgs/by-name/sa/sandlock/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "--skip=procfs::sock_diag::tests::kernel_dumps_match_descriptor_cookies_for_all_tables"
> +    "--skip=procfs::sock_diag::tests::kernel_dump_retains_owned_sockets_across_multiple_datagrams"
> +    # Claims 40000 names, past the build sandbox resource limits
> +    "--skip=control::ownership::tests::catalog_grows_past_31000_and_reuses_indexed_reservations"
> +  ];
> +
> +  postInstall = ''
> +    rm -f $out/lib/*.a

(non blocking) Is cargo adding static libraries to the out dir
