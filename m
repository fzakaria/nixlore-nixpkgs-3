From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: document buildGoModule changes better.
Date: Wed, 20 May 2020 10:00:48 +0000
Message-ID: <88258.rc427889706@nixpkgs.nixlore.dev>
In-Reply-To: <88258.patch.834ef12d4f58@nixpkgs.nixlore.dev>
References: <88258@nixpkgs.nixlore.dev> <88258.patch.834ef12d4f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88258#discussion_r427889706
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -128,8 +128,16 @@ services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
> [...]
> -     fetched version data. This is currently a warning, but will be removed in the next release.
> +     <literal>buildGoModule</literal> now internally creates a vendor directory
> +     in the source tree for downloaded modules instead of using go's <link
> +     xlink:href="https://golang.org/cmd/go/#hdr-Module_proxy_protocol">module
> +     proxy protocol</link>. This storage format is simpler and therefore less
> +     likekly to break with future versions of go. As a result
> +     <literal>buildGoModule</literal> switched from
> +     <literal>vendorSha256</literal> to the <literal>modSha256</literal>

Shouldn't this be "[...] switched from `modSha256` to the `vendorSha256` attribute"?
