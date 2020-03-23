From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Mon, 23 Mar 2020 10:23:55 +0000
Message-ID: <82711.c602507200@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#issuecomment-602507200
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Izorkin Sorry, I have a hard time understanding. Can you explain what you figured out?
> 
Automatically loaded 2 libraries through `LD_PRELOAD`
```
"${pkgs.jemalloc450}/lib/libjemalloc.so";
"${pkgs.jemalloc}/lib/libjemalloc.so";
```
There was a conflict between versions

> This PR now seems to flip the default of "disableInitExecTls", instead of the override already present in nixpkgs?

Yes.
TokuDB plugin builded with only disabled initial-exec-tls.
Now Jemalloc 4 is used only in mariadb. Сan disable initial-exec-tls.
