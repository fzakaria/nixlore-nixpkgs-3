From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sun, 10 Jun 2018 14:11:29 +0000
Message-ID: <41722.rc194258621@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234357@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r194258621
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -7,7 +7,7 @@
>  , libxslt
>  , libxml2
>  
> -, enableSSL ? true
> +, enableSystemTls ? true, mbedtls ? null

I can imagine encryption to be disabled on embedded devices or local server in protected network.

Using bundled libraries is inherently less secure than using the system one. Nixpkgs maintainers can apply security fixes and update the library globally, long before hiawatha or other consumer updates. As for the link, I think it refers to memory safety (as usual with shared memory and concurrency), different applications would use different memory ranges.
