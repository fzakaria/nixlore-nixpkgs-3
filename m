From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Wed, 07 Aug 2019 19:56:32 +0000
Message-ID: <65802.c519246121@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-519246121
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one thing, I would say more arenas means worse fragmentation on average (this should be clear because even if you need only 1 byte, the memory of all other arenas are off limits contrasted with the 1 arena case, where all threads share "holes").

Mh. I guess I'm not quite convinced that this will lead to 16G used memory or confuse the kernel enough to forbid further overcommit. It should mean that only one page per area is actually mapped to physical memory, right? But there may be some complex interplay of memory virtualization, overcommit and fragmentation. And apparently reducing it does fix the problem (but so does reducing the JVMs memory, so it may only be part or symptom of a problem).

So should we just limit the amount of areas during sage tests? Or propose the limit to upstream sage? Or limit it in nix in general?

> Also the nthreads setting here doesn't necessarily mean the same thing for all of us, because java itself will size threadpools based on cores as mentioned above, so there is a multiplier here for each process, and that is smaller on your 4 cores. And if there are less threads, the chances for a problem decrease as well.

Good point. Sage creating a jmol subprocess in each thread, which probably again forks multiple subprocesses or threads is probably a big factor here.

>     1. he says >2x cores threads is insane, and we have that

Well he says that its generally not advantageous for performance to have more than 2c threads in a single application, which is probably true in most cases. But that doesn't say anything about the fragmentation issue. I just increased the threads to try to reproduce the problem, but your argument that jmol may still limit its thread usage by the amount of cores is a good one.
