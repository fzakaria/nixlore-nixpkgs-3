From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Thu, 01 Sep 2016 10:06:32 +0000
Message-ID: <18183.c244034884@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-244034884
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in `/etc/nsswitch.conf` (excluding non-relevant parts):

```
hosts:     files dns myhostname mymachines
networks:  files dns
```

So maybe it's because the `dns` returns an error before `myhostname` gets a chance to do its magic?
