From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: init at 1.0.0
Date: Fri, 28 Oct 2016 18:47:42 +0000
Message-ID: <19944.c256998626@nixpkgs.nixlore.dev>
In-Reply-To: <19944@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944#issuecomment-256998626
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it built and executed, this is the contents of my `~/.zcash/zcash.conf` 

```
$ cat zcash.conf 
addnode=cn1-zcash.flypool.org:3333
rpcuser=zcHtaXQetFbFrwjmVmLhiYmCW9QPbQWYzcaWpq1h33BDAVmjNGmot2FFbVVXGqjRxKh6HNpg2gWwWBSwjLsYA7PFKCxb2Wg
rpcpassword=x
genproclimit=-1
gen=1
```

and I'm still getting 

```
You are running 8 mining threads.

Since starting this node 3 minutes, 51 seconds ago:
- You have validated 0 transactions!
- You have contributed 0.0000 Sol/s on average to the network solution rate.
- You have completed 0 Equihash solver runs.
```

the `~/.zcash/debug.log` looks like this:

```
2016-10-28 18:43:16 ZcashMiner started
2016-10-28 18:43:16 ZcashMiner started
2016-10-28 18:43:16 ZcashMiner started
2016-10-28 18:43:16 ZcashMiner started
2016-10-28 18:43:18 connect() to 82.76.162.247:8233 failed after select(): Connection refused (111)
2016-10-28 18:43:23 connect() to 107.170.207.39:8233 failed after select(): Connection refused (111)
2016-10-28 18:43:27 Loading addresses from DNS seeds (could take a while)
2016-10-28 18:43:43 connect() to 178.151.183.157:8233 failed after select(): Connection refused (111)
2016-10-28 18:44:04 26 addresses found from DNS seeds
2016-10-28 18:44:04 dnsseed thread exit
2016-10-28 18:44:43 socket recv error Connection reset by peer (104)
2016-10-28 18:44:57 socket recv error Connection reset by peer (104)
```

Do you see any problems? Something isn't right...
