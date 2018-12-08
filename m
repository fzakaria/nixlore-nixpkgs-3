From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnstat: 1.18 -> 2.1
Date: Sat, 08 Dec 2018 09:10:00 +0000
Message-ID: <51691.c445444570@nixpkgs.nixlore.dev>
In-Reply-To: <51691@nixpkgs.nixlore.dev>
References: <51691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51691#issuecomment-445444570
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried `vnstatd` in foreground mode
```shell
$ sudo ./result/bin/vnstatd -n
Zero database found, adding available interfaces...
Interface "enp0s3" added with 1000 Mbit bandwidth limit.
-> 1 new interface found.
Limits can be modified using the configuration file. See "man vnstat.conf".
Unwanted interfaces can be removed from monitoring with "vnstat --remove".
Info: vnStat daemon 2.1 started. (pid:5489 uid:0 gid:0)
Info: Monitoring (1): enp0s3 (1000 Mbit)
```

Then some stats over 5minutes
```shell
$ ./result/bin/vnstat -i enp0s3 -5

 enp0s3  /  5 minute

         time        rx      |     tx      |    total    |   avg. rate
     ------------------------+-------------+-------------+---------------
     2018-12-08
         10:00           0 B |         0 B |         0 B |     0,00 bit/s
         10:05      9,55 KiB |    9,50 KiB |   19,05 KiB |   520,00 bit/s
     ------------------------+-------------+-------------+---------------
```
