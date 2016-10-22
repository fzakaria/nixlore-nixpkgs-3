From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Sat, 22 Oct 2016 08:36:24 +0000
Message-ID: <19064.c255515303@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-255515303
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan do you have any idea how to fix the problem with python bindings?
It looks like standard mesos build links ext python modules less dynamically. `_executor.so` and `_shceduler.so` are smaller in nix than when I build it outside nix.
There's easy test for it:

```
$ nix-shell -p mesos
$ echo -e "from mesos.executor import MesosExecutorDriver\nfrom mesos.scheduler import MesosSchedulerDriver\n" | python
```

I can't find a way to fix it :/
