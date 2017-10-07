From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sat, 07 Oct 2017 14:57:15 +0000
Message-ID: <30193.rc143332766@nixpkgs.nixlore.dev>
In-Reply-To: <30193.patch.ca0e39b03cc9@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev> <30193.patch.ca0e39b03cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#discussion_r143332766
X-GitHub-Login: Mic92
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

Does makes biboumi reading its configuration always from `$out` or can this be overwritten via command line?
