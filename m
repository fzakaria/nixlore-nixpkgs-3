From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion3: groff -> mandoc & fix build
Date: Tue, 20 Sep 2016 11:47:36 +0000
Message-ID: <18746.c248278575@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746#issuecomment-248278575
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Especially when updating it doesn't mean recompiling systemd...

But wouldn't `mandoc` be used to generate `systemd`'s manual or whatever `groff` is doing now? If so, updating `mandoc` would still trigger a rebuild of `systemd`, like it would trigger a rebuild of any package that used `mandoc` as part of the build where they had previously relied on `groff`, or am I missing something?

Note that all the references `groff` picks up comes from `stdenv` or `perl`, nowhere else. Changing basically anything in `groff`'s transitive closure will probably imply a full rebuild, through no fault of `groff`'s. Changing `attr` or `acl` triggers `stdenv` rebuild just as much as bumping `glibc` does.

I just don't see the argument that `mandoc` reduces rebuilds nor that `groff` currently causes undue volalility.

Anyway, you can of course proceed as you like, but in your position I'd ask whether core people agree with the general idea first, to ensure that it's not all for naught. Also, for strategic reasons, I'd collect the work in a single series without unrelated changes thrown in, to facilitate review and testing.
