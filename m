From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Mon, 07 Dec 2015 07:19:44 +0000
Message-ID: <1248.c162435650@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162435650
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did it:

```
$ cat /etc/hosts 
127.0.0.1 localhost
::1 localhost

127.0.0.1 crystal
```

But don't think it is the right solution.
This way `hostname -s` works but it is slow:

```
$ time hostname -s
crystal

real    0m15.019s
user    0m0.002s
sys 0m0.000s
```
