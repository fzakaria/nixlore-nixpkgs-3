From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Thu, 31 Aug 2017 07:27:24 +0000
Message-ID: <27958.c326213673@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-326213673
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the test doesn't always succeed. I [described](https://lists.strongswan.org/pipermail/users/2017-August/011446.html) the failure on the strongSwan mailinglist but I will copy it below.

@aszlig since you were so helpful with the last issue do you have an idea what's going wrong?

I noticed that my test succeeds most of the time but I just observed a test run where carol keeps trying to ping alice but fails each time. The [following line from the test log](https://gist.github.com/basvandijk/a2de93d8c93ce925838c1dbf2ee1d925) seems suspect:

```
carol# [ 4.538963] charon-systemd[716]: received NO_PROPOSAL_CHOSEN notify error
```

I haven't looked into this error yet but I suspect it's a concurrency issue. Note that [all machines start up at the same time](https://github.com/LumiGuide/nixpkgs/blob/b1bab8cff348ac743ecc6734f1852a16db41a9a2/nixos/tests/strongswan-swanctl.nix#L151). I think if I first start moon, wait for the strongswan-swanctl.service to start
and then start carol it always succeeds. But I rather not introduce that sequentialism and I suspect that strongSwan should be able to handle not fully booted gateways and that I just forgot to configure
some option somewhere.

Any ideas why the test sometimes fails?
