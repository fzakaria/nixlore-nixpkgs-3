From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Sun, 24 Jul 2016 19:23:02 +0000
Message-ID: <16273.c234796582@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234796582
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@swarren83 sorry for postmerge comment.

You configure Java Xms and Xmx as `heapSize` and `maxMemory`, but according to my java experience, these namings and descriptions are close to lie in some examples.
- firstly, java heap size _can be_ larger than `heapSize` you configure, because jvm is free to increase heap size, and very unlikely to decrease. 
- secondly, java process memory size _can be_ larger than `maxMemory`, because java process memory contains not only heap, but: stack memory, direct memory, GC internal memory, classloader memory and so on. All in all, it can grow (in my production use cases) up to 1.7 GB, though actual additional size hardly can be precomputed (usually because of unknown GC internal memory).

So relying on `maxMemory` will be wrong in constrained resources scenarios.

To fix this issue:
- drop these options, include recommended defaults in examples, let the users configure them manually
- rename heapSize -> initialJavaHeapSize, maxMemory -> maxJavaHeapMemory

What do you think about this?
