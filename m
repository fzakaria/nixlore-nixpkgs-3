From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Thu, 09 Aug 2018 17:24:40 +0000
Message-ID: <40932.c411834412@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-411834412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not?
```
nix-repl> vhost = { }

nix-repl> !(vhost ? sslCertificate)
true

nix-repl> vhost = { sslCertificate = ""; }

nix-repl> !(vhost ? sslCertificate) 
false
```
