From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add /nix/store with correct permissions
Date: Mon, 16 Apr 2018 01:33:45 +0000
Message-ID: <38837.c381456139@nixpkgs.nixlore.dev>
In-Reply-To: <38837@nixpkgs.nixlore.dev>
References: <38837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38837#issuecomment-381456139
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this as well:

```
> docker run sangha-api:deployment
/bin/sangha: error while loading shared libraries: libpthread.so.0: cannot open shared object file: Permission denied
```

Applying this patch seems to fix the problem. We should make sure the tests pass again and add a regression test, though.
