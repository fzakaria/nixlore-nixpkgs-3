From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 29 Mar 2020 06:41:59 +0000
Message-ID: <82711.c605590913@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#issuecomment-605590913
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain why this was closed?

I do not know how correct to loading malloc-lib.

Added to my config this variant.
```
  nixpkgs.overlays = [
    (self: super: {
      jemalloc-mariadb = pkgs.jemalloc450.override {
        disableInitExecTls = true;
      };
    })
  ];

```
```
       ### TokuDB
-      malloc-lib = ${pkgs.jemalloc450}/lib/libjemalloc.so
+      malloc-lib = ${pkgs.jemalloc-mariadb}/lib/libjemalloc.so
```
