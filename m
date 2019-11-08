From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Fri, 08 Nov 2019 01:56:06 +0000
Message-ID: <72862.c551348946@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#issuecomment-551348946
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on Ubuntu 18.04:

```
lordcirth@nezha:~/gitRepos/nixpkgs$ nix-build -A redis -o redis
lordcirth@nezha:~/gitRepos/nixpkgs$ nix-build -A ntopng -o ntopng
lordcirth@nezha:~/gitRepos/nixpkgs$ ./redis/bin/redis-server
lordcirth@nezha:~/gitRepos/nixpkgs$ mkdir /var/lib/ntopng
# I didn't want to create an ntopng user just for this
lordcirth@nezha:~/gitRepos/nixpkgs$ chmod 777 /var/lib/ntopng
lordcirth@nezha:~/gitRepos/nixpkgs$ sudo ./ntopng/bin/ntopng
```

Seems to work.
