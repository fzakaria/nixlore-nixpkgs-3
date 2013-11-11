From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] HTTPD: Check for SSL Cert value before building with SSL support.
Date: Mon, 11 Nov 2013 07:19:42 +0000
Message-ID: <1178.c28178614@nixpkgs.nixlore.dev>
In-Reply-To: <1178@nixpkgs.nixlore.dev>
References: <1178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1178#issuecomment-28178614
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the "httpd.globalRedirect" option is an empty string, it renders the "RedirectPermanent" option in the httpd conf file with only one argument. This error message appears in my systemd journal:

```
httpd[3294]: Syntax error on line 169 of /nix/store/bv3xf0fzhjld68ml2spz2r2djx
httpd[3294]: RedirectPermanent takes two arguments, a document to be redirecte
```

Can I include this fix in this patch?
