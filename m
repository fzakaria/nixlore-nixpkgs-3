From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Wed, 07 Aug 2019 16:47:09 +0000
Message-ID: <65802.c519178810@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-519178810
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You said that you have a `0` in `/proc/sys/vm/overcommit_memory`, and that [means](http://engineering.pivotal.io/post/virtual_memory_settings_in_linux_-_the_problem_with_overcommit/)

> The Linux kernel is free to overcommit memory, a heuristic algorithm is applied to figure out if enough memory is available

So basically overcommit is unlimited and the kernel only stops if the actual physical memory is exhausted. Am I misunderstanding something?
