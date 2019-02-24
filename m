From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Sun, 24 Feb 2019 17:33:05 +0000
Message-ID: <56306.c466797590@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-466797590
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I don't think there is any test failing, I wrote about the test case I provided in the issue.

I see the problem with `net.ipv6.conf.all.use_tempaddr`. If there is no easy way, maybe the way to go is to generate

```
...
  networking.interfaces = {
    wlp3s0 = {};
    enp0s25 = {};
  };
...
```

into `hardware-configuration.nix`?
