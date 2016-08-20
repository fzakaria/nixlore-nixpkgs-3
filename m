From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create virtual ip
Date: Sat, 20 Aug 2016 12:04:31 +0000
Message-ID: <10909.c241196207@nixpkgs.nixlore.dev>
In-Reply-To: <10909@nixpkgs.nixlore.dev>
References: <10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-241196207
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this configuration.

```
boot.kernelModules = ["dummy"];
networking.interfaces = {
  dummy0.ip4 = [{
    address = "172.16.0.1";
    prefixLength = 24;
  }];
};
```

It seems to work fine without touching my real interfaces nor interfering with NetworkManager.

I'm a networking newbie so I don't know exactly what a `dummy` interface is, but it seems to work for me as a virtual local interface.
