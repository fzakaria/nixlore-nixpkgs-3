From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 16:48:07 +0000
Message-ID: <80931.rc383993538@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383991798@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383991798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383993538
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      sha256 = "0jxzsgxz6y1a4mvwk6d5carxv4nxsswpfs1a6jkplzy2gr0g8281";
> +    })
> +  ];
> +
> +  patchFlags = [ "-p1" "systemd/smartdns.service" ];
> +
> +  postPatch =
> +    "substituteInPlace systemd/smartdns.service --replace /usr/bin/smartdns $out/bin/smartdns";

Why? shouldn't I keep it in one-liner form?
