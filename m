From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Wed, 07 Aug 2019 17:47:03 +0000
Message-ID: <65802.c519200919@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-519200919
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For one thing, I would say more arenas means worse fragmentation on average (this should be clear because even if you need only 1 byte, the memory of all other arenas are off limits contrasted with the 1 arena case, where all threads share "holes").
Also the nthreads setting here doesn't necessarily mean the same thing for all of us, because java itself will size threadpools based on cores as mentioned above, so there is a multiplier here for each process, and that is smaller on your 4 cores. And if there are less threads, the chances for a problem decrease as well.

Regarding that link it's quite interesting. I have two comments though:
1) he says >2x cores threads is insane, and we have that

2)
> It is of course a problem if RSS is also high and in such cases one should look at the possibility of of a memory leak within to process and if that is not the problem, then fragmentation within the arenas. There are tuning options available to reduce fragmentation.

So the problem is there (since we're OOMing), but maybe there are cooler options, although I'm not sure which ones he means. You could reduce your memory until failure or maybe evaluate with pmap, then find a different option set for research purposes :)
