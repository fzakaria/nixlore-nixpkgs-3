From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx: Support both HTTP and HTTPS in a single virtualHost
Date: Sat, 06 May 2017 19:47:15 +0000
Message-ID: <25533.c299661978@nixpkgs.nixlore.dev>
In-Reply-To: <25533@nixpkgs.nixlore.dev>
References: <25533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25533#issuecomment-299661978
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily for nginx it's an easy fix:
```
 enableSSL = true;
 extraConfig = ''
   listen 80;
 '';
```
I was bitten by this too.

----
As for additional hostnames, there exist https://nixos.org/nixos/options.html#serveraliases
