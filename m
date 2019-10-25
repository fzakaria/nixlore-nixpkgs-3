From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: tests on macos fail
Date: Fri, 25 Oct 2019 23:05:40 +0000
Message-ID: <70994.c546539820@nixpkgs.nixlore.dev>
In-Reply-To: <70994@nixpkgs.nixlore.dev>
References: <70994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70994#issuecomment-546539820
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli actually Darwin was [skiped in that PR](https://github.com/NixOS/nixpkgs/pull/71612/files#diff-4746b81564a01e241a84d455575437e7R225).

I was running into this error before, the `No such file or directory` for an execvp call. When debugging that one, I found that it was an empty string `''`as the last argument which the call was parsing as a file. I'm wondering if this the same situation, passing [the flag `--verbose_failures` should reveal that](https://github.com/NixOS/nixpkgs/pull/63879#issuecomment-506584735).
