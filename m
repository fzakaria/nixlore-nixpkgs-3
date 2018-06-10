From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sun, 10 Jun 2018 08:19:59 +0000
Message-ID: <41722.rc194249588@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234357@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r194249588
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

System-wide thread-able dynamic library - makes it a less secure variant to bundled library. 
Through threading process in some cases some information can be shared, or gathered.
https://tls.mbed.org/kb/development/thread-safety-and-multi-threading

That is why I made this switch. For truly paranoid people to crank-up the security more.

Sigh. Of course, everything always has some security explanation.

---
P.S.

As this is secure server - I enabled TLS by default.
Case when TLS would not be needed, but secure server needed - is possible, but probably not a spread case.

---
