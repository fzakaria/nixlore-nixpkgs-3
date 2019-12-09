From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 16:58:18 +0000
Message-ID: <75328.rc355566477@nixpkgs.nixlore.dev>
In-Reply-To: <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.patch.8b8458ade5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355566477
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,213 @@
> [...]
> +    "--enable-crashreporter"
> +    "--enable-default-toolkit=${toolkitValue}"
> +    "--enable-js-shell"
> +    "--enable-startup-notification"
> +    "--enable-system-ffi"
> +    "--enable-system-pixman"
> +    "--enable-system-sqlite"
> +    #"--enable-content-sandbox" # TODO: probably enable after 54

If this is like Firefox then that flag doesn't exit anymore and we should remove it from here. Can you verify?
