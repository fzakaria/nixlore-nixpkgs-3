From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 19:36:24 +0000
Message-ID: <75328.rc355643467@nixpkgs.nixlore.dev>
In-Reply-To: <75328.rc355567107@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.rc355567107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355643467
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,213 @@
> [...]
> +    "--enable-system-ffi"
> +    "--enable-system-pixman"
> +    "--enable-system-sqlite"
> +    #"--enable-content-sandbox" # TODO: probably enable after 54
> +    #"--enable-system-cairo"
> +
> +    "--disable-gconf"
> +    "--disable-necko-wifi" # maybe we want to enable this at some point

From IRC:
`i dont know either honestly  .. necko is networking libraries... it might have something to do with captive portal detection`

Gentoo[1] has this enabled for all systems with wifi.

[1]: https://gitweb.gentoo.org/repo/gentoo.git/tree/mail-client/thunderbird/thunderbird-68.3.0.ebuild#n545
