From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:24:40 +0000
Message-ID: <80931.rc383948937@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383948937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +        "https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns";
> +      sha256 = "0jxzsgxz6y1a4mvwk6d5carxv4nxsswpfs1a6jkplzy2gr0g8281";
> +    })
> +  ];
> +
> +  prePatch = "chmod -R +w ../systemd";
> +
> +  patchFlags = [ "-p1" "../systemd/smartdns.service" ];

This will be problematic when multiple patches are added. Perhaps remove the `sourceRoot` invocation – that should allow you to get rid of the `prePatch` as well.

You will need to add `makeFlags = [ "-C" "src" ];` or `preBuild = ''cd src'';` instead.
