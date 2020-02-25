From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 17:01:37 +0000
Message-ID: <80931.rc384002585@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383991798@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383991798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r384002585
X-GitHub-Login: jtojnar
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

This is a convention to make the diffs clean when adding new commands to the `postPatch` section.
