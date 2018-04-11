From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Wed, 11 Apr 2018 20:55:56 +0000
Message-ID: <38636.c380592799@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380592799
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Now, how would you have avoided it ? I was indeed quite ashamed by this abysmal performance but could not find a perfect way to avoid it in the future.

GitHub search really failed me here. "[git 2.17](https://github.com/NixOS/nixpkgs/issues?q=git+2.17)" did not give anything meaningful. It turns out that "[git 2.17.0](https://github.com/NixOS/nixpkgs/issues?q=git+2.17.0)" does. Even better would be to search for "git 2.17.0 in:title", but it gives about the same results. So this could be seen as my mistake, at least partially.

We could write a bot to detect identical PRs. It should be quite simple, and entertaining.

Another way to look at it could be to have better tests. I think people are afraid of them because they can discard a whole valid package compilation. This means we need more tests, and we need to make them independent from packages compilation. See the excellent talk from @Profpatsch at [NixCon](http://nixcon2017.org/#saturday): "Test ALL the things" ([youtube](https://www.youtube.com/watch?v=5Z7IckV6gao&index=14&list=PLgknCdxP89ReQzhfKwMYjLdwWsc7us8ns)) ([slides](http://profpatsch.de/talks/nix/nixpkgs-tests/#/sec-title-slide))

/cc @Profpatsch because this could be seen as a good use-case or example.
