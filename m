From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_7: 7.0.1 -> 7.1.0
Date: Thu, 02 May 2019 00:09:13 +0000
Message-ID: <60068.c488509608@nixpkgs.nixlore.dev>
In-Reply-To: <60068@nixpkgs.nixlore.dev>
References: <60068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60068#issuecomment-488509608
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So looking at the test in question... it looks like it wants to check basic perf events fire, but it tests with the execution of a literally empty lambda (?!):

https://github.com/llvm/llvm-project/blob/1feaee52ff70948747251d83690de3ee35709a61/llvm/unittests/tools/llvm-exegesis/PerfHelperTest.cpp#L26

Perhaps it's intentionally testing the edge case ("ensure at least one event is triggered")?

Brainstorming-style, do we know that this builder supports performance counters? Cloud infrastructure often has limited support for this, no clue what the situation is with aarch64 but that might be worth checking.
