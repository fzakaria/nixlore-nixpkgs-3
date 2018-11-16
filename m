From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Fri, 16 Nov 2018 14:10:14 +0000
Message-ID: <50316.c439404201@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-439404201
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not entirely sure why we don't just use `enable-cache no`   (which is actually the default, if no config is present) in the cases where  both `negative-ttl` and `positive-ttl` are `0`.  I'm currently not on a NixOS machine, so I can't test if stuff breaks if we do that.   @dezgeg you knew this right?

If it isn't neccessery we can just change the entire `nscd.conf` to:

```
enable-cache            hosts           yes
positive-time-to-live   hosts           600
negative-time-to-live   hosts           0
suggested-size          hosts           211
check-files             hosts           yes
persistent              hosts           no
shared                  hosts           yes
```
and the rest is implied to have the cache `disabled`
