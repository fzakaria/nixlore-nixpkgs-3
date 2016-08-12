From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] caddy: 0.8.3 -> 0.9
Date: Fri, 12 Aug 2016 14:42:23 +0000
Message-ID: <17680.c239465087@nixpkgs.nixlore.dev>
In-Reply-To: <17680@nixpkgs.nixlore.dev>
References: <17680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17680#issuecomment-239465087
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to update **lego** to fix https://github.com/mholt/caddy/issues/968

```
# github.com/mholt/caddy/caddytls
go/src/github.com/mholt/caddy/caddytls/tls.go:83: assignment count mismatch: 3 = 2
go/src/github.com/mholt/caddy/caddytls/tls.go:96: assignment count mismatch: 3 = 2
```

and **dns** to fix https://github.com/xenolf/lego/issues/250

```
# github.com/xenolf/lego/acme
go/src/github.com/xenolf/lego/acme/dns_challenge.go:167: unknown dns.Client field 'Timeout' in struct literal
go/src/github.com/xenolf/lego/acme/dns_challenge.go:171: unknown dns.Client field 'Timeout' in struct literal
```

Now it builds on OS X.

I hate that Go packages don't specify which version of a dependency they need and that librarys don't have stable releases! That makes packaging really hard and prevents reproducible builds.
