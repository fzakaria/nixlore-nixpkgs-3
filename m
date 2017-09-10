From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitolite may fail to initialize if dataDir is on non-root filesystem
Date: Sun, 10 Sep 2017 11:42:09 +0000
Message-ID: <29195.c328337278@nixpkgs.nixlore.dev>
In-Reply-To: <29195@nixpkgs.nixlore.dev>
References: <29195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29195#issuecomment-328337278
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a solution:

```
systemd.services.gitolite-init.unitConfig.RequiresMountsFor = services.gitolite.dataDir;
```

All in all, I find it quite weird that systemd doesn't wait for all filesystems listed in `/etc/fstab` to become available before declaring that `basic.target` is reached, or do something else to delay startup of "regular" services until every declared filesystem is ready. Without this delay, every service that works with files can suffer from a problem like this one, and needs to be safeguarded individually. (`services.mysql` already does this, for example.)
