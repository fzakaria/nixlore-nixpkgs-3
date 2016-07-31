From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Sun, 31 Jul 2016 20:22:59 +0000
Message-ID: <17407.c236454329@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236454329
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I recall our long private email thread on the subject. Things have only gotten worse since then. 
So I will copy and paste the patch requirements here so everyone is clear what a correct patch means:

```
2.3.1) Maintainers and Contributors MUST have a Platform account and SHOULD use their real names or a well-known alias.
2.3.2) A patch SHOULD be a minimal and accurate answer to exactly one identified and agreed problem.
2.3.3) A patch MUST adhere to the code style guidelines of the project if these are defined.
2.3.4) A patch MUST adhere to the "Evolution of Public Contracts" guidelines defined below.
2.3.5) A patch SHALL NOT include non-trivial code from other projects unless the Contributor is the original author of that code.
2.3.6) A patch MUST compile cleanly and pass project self-tests on at least the principle target platform.
2.3.7) A patch commit message MUST consist of a single short (less than 50 characters) line stating the problem ("Problem: ...") being solved, followed by a blank line and then the proposed solution ("Solution: ...").
2.3.8) A "Correct Patch" is one that satisfies the above requirements.
```

We change the building process so that we can get it under an hour for most cases. Incremental Compilation is a possible solution. Zipf's law must be factored into this, we cannot just discard a more efficient process just because a change to `glibc` will blow the build time. Yes there will be scenarios where low level changes have huge knockon effects. People will learn and facepalm and get better over time.

2.3.7) a minor fix comes from a problem... which is still a problem so I don't see a net negative. Besides, it's super helpful to see what the problem is than read some message about _what_ changed, by far I'd like to see _why_ it needed to change.

I don't think there would be a shortage of maintainers if C4 was adopted, as their responsibilities are to check the above points, which is trivial compared to today's process. The current process grinds maintainers down, makes them a bottle neck and burns them out. Who wants to be a maintainer in such a system?
