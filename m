From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems trying to fix tvheadend build on hydra
Date: Tue, 30 Jun 2015 11:05:29 +0000
Message-ID: <8570.c117126107@nixpkgs.nixlore.dev>
In-Reply-To: <8570@nixpkgs.nixlore.dev>
References: <8570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8570#issuecomment-117126107
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce the build failure, the relevant part of the log is

```
fetching dvb-scan files ...                       fail
ERROR: Failed to fetch dvb-scan data (use --disable-dvbscan)
```

I guess this worked for you because you don't chroot builds enabled (see `nix.useChroot`). I fixed the build in 18308e6b563cef25f126cd434255f236ebdd6cde by disabling dvbscan. I think this is fine, as you can always run dvbscan later on manually.
