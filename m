From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sat, 07 Oct 2017 18:09:19 +0000
Message-ID: <30193.rc143336936@nixpkgs.nixlore.dev>
In-Reply-To: <30193.rc143332766@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev> <30193.rc143332766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#discussion_r143336936
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/biboumi/default.nix b/pkgs/servers/xmpp/biboumi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [ cmake libuuid expat sqlite git libiconv libidn botan2
> +    systemd pkgconfig udns ];
> +
> +  preConfigure = ''
> +    grep -lr /etc/biboumi . | while read f
> +    do
> +      substituteInPlace $f --replace /etc/biboumi $out/etc/biboumi

the config file is a cmdline argument, but "make install" fails without this adjustment.
