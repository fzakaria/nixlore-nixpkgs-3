From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable fragile tests on darwin
Date: Sun, 08 Jan 2017 16:10:45 +0000
Message-ID: <21741.c271160444@nixpkgs.nixlore.dev>
In-Reply-To: <21741@nixpkgs.nixlore.dev>
References: <21741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21741#issuecomment-271160444
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep in mind that most people are working on nixpkgs in their free time (I am) and that most people don't get paid for doing so (I'm not). The maintainers provided feedback to your pull request in under two hours, and a (hopefully) complete fix was pushed to master in under 24 hours. I hardly find that slow or un-responsive.

As for the critique for the preferred method of patching the issue: Feel free to open a discussion. I can hardly stand the `sed`-syntax, especially when it goes over multiple lines. Please consider this as well as the "silent failure" behavior of `sed` if something, for example the function name, changes. 

Personally I find the second issue the most problematic with the approach: Imagine the function names change. This will lead to `sed` failing to patch out the tests, which then will cause problems on hydra again. Some maintainer investigating this will take a look, see that this issue is supposed to be patched because of the `sed` line, but will never know that the line is actually a no-op. He'll have to manually run the `sed` call and compare the outputs to see that.

The `patch`-approach will cause a build error as soon as the names change, saying exactly which patch doesn't apply where anymore, making it easy to spot the issue.
