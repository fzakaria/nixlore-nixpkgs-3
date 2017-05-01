From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Mon, 01 May 2017 17:12:56 +0000
Message-ID: <25205.c298377074@nixpkgs.nixlore.dev>
In-Reply-To: <25205@nixpkgs.nixlore.dev>
References: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205#issuecomment-298377074
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO performance is acceptable (faster than a subsequent compiler, and .rsp files are rarely used), although a compiled parser would beat it: you can perform a realistic test with
```
source utils.sh
seq -f argument%.0f 100 > test.rsp
expandResponseParams @test.rsp
```
On my machine this 1KB file is parsed in 0.13 seconds.
