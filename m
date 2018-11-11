From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 13:31:10 +0000
Message-ID: <50231.c437670448@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437670448
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's a sandboxing thing that changes things about stdout encoding?

I tried

```
# nix-store --realise /nix/store/hv3rf9ypck00nhy65dd1jwc272ycqhcb-python3.6-u-msgpack-python-2.4.1.drv --option build-use-sandbox true
```

but it fails just as much as leaving `--option build-use-sandbox true` away.
