From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Thu, 09 Aug 2018 18:10:50 +0000
Message-ID: <40932.c411847830@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-411847830
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, actually it did not:

```
error: The option `services.nginx.virtualHosts.aaaaaDefault.sslCertificate' is used but not defined.
(use '--show-trace' to show detailed location information)
```

I just changed `(optionalAttrs (vhost.sslCertificate == null))` above to `(optionalAttrs !(vhost ? sslCertificate))`. And `tryEval` also doesn't work, this seems to evaluate weirdly.
