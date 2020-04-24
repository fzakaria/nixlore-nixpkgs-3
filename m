From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] pythonPackages.stem: unmarked as broken
Date: Fri, 24 Apr 2020 18:06:40 +0000
Message-ID: <85896.c619166022@nixpkgs.nixlore.dev>
In-Reply-To: <85896@nixpkgs.nixlore.dev>
References: <85896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85896#issuecomment-619166022
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best as I can tell, it fails on python3.8 due to ``platform.linux_distribution()`` [being removed on py38](https://docs.python.org/3.7/library/platform.html#platform.linux_distribution) (see ofborg log, relevant line I found):   
```
operating system version...                          failed
module 'platform' has no attribute 'linux_distribution'
```
If you want to unbreak, you should either patch it or see if there's a new upstream version that works with py38
