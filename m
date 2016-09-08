From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Disabling IPv6
Date: Thu, 08 Sep 2016 11:16:21 +0000
Message-ID: <13293.c245566940@nixpkgs.nixlore.dev>
In-Reply-To: <13293@nixpkgs.nixlore.dev>
References: <13293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13293#issuecomment-245566940
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tohl You can always use regular sysctls for that:

```
boot.kernel.sysctl."net.ipv6.conf.eth0.disable_ipv6" = true;
```

Closing as the wiki content is in the manual. Thanks!
