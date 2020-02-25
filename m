From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 17:10:41 +0000
Message-ID: <80931.rc384008291@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383991324@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383991324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r384008291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      url =
> +        "https://git.archlinux.org/svntogit/community.git/plain/trunk/systemd.patch?h=packages/smartdns&id=c15e81742c93e24c47de59a956f1d0d0f7156f0a";
> +      name = "systemd.nix";
> +      sha256 = "0jxzsgxz6y1a4mvwk6d5carxv4nxsswpfs1a6jkplzy2gr0g8281";
> +    })
> +  ];
> +
> +  patchFlags = [ "-p1" "systemd/smartdns.service" ];

Hmm, you are right, the Arch patch uses a wrong path. I suggest passing `extraPrefix = "systemd";` to `fetchpatch` to mitigate the need for `patchFlags`. The hash will need to be changed if you do that since `extraPrefix` changes the patch.
