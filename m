From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk take over 5 hours
Date: Tue, 07 Aug 2018 08:57:29 +0000
Message-ID: <44574.c410985573@nixpkgs.nixlore.dev>
In-Reply-To: <44574@nixpkgs.nixlore.dev>
References: <44574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44574#issuecomment-410985573
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick local test with `maintainers/scripts/test-eval-release.sh` shows no change between last fast eval 1471874 and first slow eval 1472026:

```
$ git rev-parse HEAD
65c43b44684506b629fd4effeeca59412344eea6

$ time maintainers/scripts/test-eval-release.sh
...
real    1m41.965s
user    2m14.220s
sys     0m4.032s

$ git rev-parse HEAD
89a89ddfb3665561a3410420634ada773dfea691

$ time maintainers/scripts/test-eval-release.sh
...
real    1m45.396s
user    2m15.783s
sys     0m3.974s
```

Edit: note that `test-eval-release.sh` sets `--eval-only`
