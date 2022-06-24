From: "xkollar" <xkollar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I configure Cassandra's data/log/etc directories?
Date: Fri, 24 Jun 2022 18:57:25 +0000
Message-ID: <43296.c1165848658@nixpkgs.nixlore.dev>
In-Reply-To: <43296@nixpkgs.nixlore.dev>
References: <43296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43296#issuecomment-1165848658
X-GitHub-Login: xkollar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this one is closed, but here is what I do (when I was looking for how do to this I found this question so hopefully it will help someone):
```
nix-shell -p 'cassandra_3_11.overrideAttrs (old: {openjdk=openjdk_headless;})'
mkdir -p /tmp/cassandra/
cp -r "$(realpath "$(dirname "$(which cassandra)")/../conf/")" /tmp/cassandra/
```

then edit `/tmp/cassandra/conf/cassandra.yaml` to write stuff to `/tmp/cassandra/`instead of `/var/lib/cassandra/` and after that
```
CASSANDRA_CONF=/tmp/cassandra/conf/ cassandra -f
```
