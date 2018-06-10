From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sun, 10 Jun 2018 15:29:28 +0000
Message-ID: <41722.rc194261171@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234357@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r194261171
X-GitHub-Login: Anton-Latukha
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

Yes. I also understood words as they are about parallel threads in one application can indirectly disclose some information to one another.

I would change comment notes.

As they are elementary, I implemented all Hiawatha build switches at this point. That looks like not too superfluous.
