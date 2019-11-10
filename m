From: "judaew" <judaew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 3.10.0 -> 3.11.0, fix build
Date: Sun, 10 Nov 2019 15:49:55 +0000
Message-ID: <73164.c552206647@nixpkgs.nixlore.dev>
In-Reply-To: <73164@nixpkgs.nixlore.dev>
References: <73164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73164#issuecomment-552206647
X-GitHub-Login: judaew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have build problems again:
```make
make[1]: *** No rule to make target 'libyara/.libs/libyara.a', needed by 'yara'.  Stop.
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1062: all-recursive] Error 1
```

I could use the patch that was used before, but I don’t think this is the best idea based on this issue: [out-of-bounds read, write in yr_execute_code](https://github.com/VirusTotal/yara/issues/891).

What are some ideas for update this package?
