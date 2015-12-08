From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 08 Dec 2015 01:47:27 +0000
Message-ID: <1248.c162732573@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162732573
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, mine resolves much faster:

```
~> time hostname -va
gethostname()=`nixie'
Resolving `nixie' ...
Result: h_name=`nixie'
Result: h_addr_list=`127.0.0.1'

hostname -va  0.00s user 0.00s system 0% cpu 0.211 total
```

```
~> time hostname -vs
gethostname()=`nixie'
Resolving `nixie' ...
Result: h_name=`nixie'
Result: h_addr_list=`127.0.0.1'
nixie
hostname -vs  0.00s user 0.00s system 0% cpu 0.221 total
```
