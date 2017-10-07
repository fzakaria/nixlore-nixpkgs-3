From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sat, 07 Oct 2017 20:47:16 +0000
Message-ID: <30193.rc143340253@nixpkgs.nixlore.dev>
In-Reply-To: <30193.rc143332771@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev> <30193.rc143332771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#discussion_r143340253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/biboumi/default.nix b/pkgs/servers/xmpp/biboumi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://git.louiz.org/biboumi/snapshot/biboumi-${version}.tar.xz";
> +    sha256 = "1la1n502v2wyfm0vl8v4m0hbigkkjchi21446n9mb203fz1cvr77";
> +  };
> +
> +  buildInputs = [ cmake libuuid expat sqlite git libiconv libidn botan2
> +    systemd pkgconfig udns ];

It will also fail to build in sandbox builds, which is what we use on hydra. So this behavior has to be prevented.
