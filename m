From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git package can't find it's ssl certs or something
Date: Sun, 28 Jun 2015 00:15:02 +0000
Message-ID: <8534.c116167399@nixpkgs.nixlore.dev>
In-Reply-To: <8534@nixpkgs.nixlore.dev>
References: <8534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8534#issuecomment-116167399
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to this obscure gist https://gist.github.com/cartazio/21523fb72db0227611ac I find out that this is just how things work. You're meant to do something like:

```
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
```

I guess it's meant to do something good for security. But it's so obscure. I'd just like to register my opinion that this is the most annoying fucking default I can even imagine.
