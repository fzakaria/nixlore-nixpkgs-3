From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Tue, 05 May 2020 21:11:15 +0000
Message-ID: <86036.c624308435@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624308435
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll take a look at that pr tonight - if something doesn't work on go 1.14
> we should ensure that we have an updated bug report to go :). Do you happen
> to know how to repro the failure? Just run it?

@c00w yes, just run it, but you'd have to provide configuration files and a backend to run it with. I'm trying to push this forward so we could implement it a module, package was just the first, intermediary, step.

FYI this is how the incompatibility "bug" looks like:
```
blockbook -blockchaincfg=/root/blockchaincfg.json -datadir=/opt/blockbook/data/db -sync -internal=:9030 -public=:9130 -explorer= -dbcache=1073741824

E0505 21:01:46.455691    1140 blockbook.go:369] rpc: json: invalid number literal, trying to unmarshal "\"/Satoshi:0.19.0.1/\"" into Number Retrying...
```

The problem, with a lengthy discussion, is described here: https://github.com/golang/go/issues/37308

> Historically, we haven't done a good job of keeping up to date on go (we
> migrated off 1.12 last week, 3 months after it was deprecated), so I'm
> trying to move everything forward onto the latest release as much as
> possible.

I understand and totally agree. You did a great job cleaning up 1.12 since it reached EOS but removing 1.13 seems to be a bit rushed.

> If we need to add go 1.13 back it's a pretty simple diff, but we should
> only do it if it's actually an upstream bug :).

I've already reported it to blockook upstream (go is also aware of this, hence the issue earlier in the comment), they are aware of it and said they'll make sure the app is rewritten before 1.13 reaches EOS but until then, I'd like to keep the package functional - for others and also so we'd be able to work on module implementation.
