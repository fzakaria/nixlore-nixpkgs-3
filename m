From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Mon, 17 Nov 2014 22:28:44 +0000
Message-ID: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Hello,

I was wondering why the `nix.proxy` option did not also export a basic `no_proxy` environment variable?

Could it not for example export a basic `no_proxy` this way?

``` sh
export no_proxy="localhost,127.0.0.1"
```

I need it when I need to test some local web app and am behind a corporate proxy.

At the moment, I'm using some .shrc setup file but it would be great if it could be dealt with the same way the other `*_proxy` variables are.

What is the recommended way for overriding such configuration?

I suppose I could use some of those variables `environment.extraInit`, `environment.interactiveShellInit` or `environment.shellInit`.

But then, the proxy perimeter becomes scattered amongst multiple variables...
I'm confused.

How do you do it?

Thanks in advance.

Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5021
