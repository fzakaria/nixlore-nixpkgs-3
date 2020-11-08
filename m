From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Sun, 08 Nov 2020 19:27:11 +0000
Message-ID: <84633.c723654324@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-723654324
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your work @m1cr0man ! I've been using the new module for three weeks now, mostly without any problem. I think the changes are really good. However, I've find a (minor) problem : switching to wildcard certificates fails because the old domain names are still requested, and the request fails because although these names are already validated, LE refuses certificate certificate requests with both a wildcard and subdomains.

```
Nov 08 19:54:49 example acme-example.com-start[32187]: 2020/11/08 19:54:49 acme: error: 400 :: POST :: https://acme-staging-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: Error creating new order :: Domain name "sub.example.com" is redundant with a wildcard domain in the same request. Remove one or the other from the certificate request., url:
```

Using `systemctl clean acme-example.com.service` fixed the problem.
