From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 16:28:29 +0000
Message-ID: <65802.c517937212@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517937212
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I don't think we can chalk it up to parallelism alone though, since I have *never* encountered this during a lot of 4-threaded builds and a few 12-threaded ones. But it seems like its almost deterministic for you (and even for two different machines? very curious). Never seen it on hydra either, though I don't know how much parallelism it uses. Doesn't look like [upstream](https://www.google.com/search?hl=en&q=%22RichReprWarning%3A%20Exception%20in%20_rich_repr_%20while%20displaying%20object%3A%20Jmol%20failed%20to%20create%20file%22%20site%3Atrac.sagemath.org) has ever seen it either.

Can you reproduce it with `--keep-failed` and check the contents of one of the files the test failures mention for more details?

Its possible that you can reproduce it quicker by running a subset of the tests in parallel -- for example all those related to plotting:
```
nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/plot" ];}'
```
