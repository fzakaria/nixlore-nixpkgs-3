From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix build recipe
Date: Tue, 22 Aug 2017 14:21:31 +0000
Message-ID: <28007.c324041781@nixpkgs.nixlore.dev>
In-Reply-To: <28007@nixpkgs.nixlore.dev>
References: <28007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28007#issuecomment-324041781
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm trying to say is that the patching of `growpart` seems utterly pointless. The `gnused` package only contains the command `sed` and the  `gawk` package contains `gawk` as well as `awk` (as a symlink), so the original `growpart` is perfectly fine as a regular package and also as part of the `initrd`, because the same dependencies are present there. I don't understand the purpose of the de-tour via `gnused`, which is *not* in the `gnused` package. Maybe this is a relic of the past?

So, no `sed`-ing and sym-linking is necessary in either case (at least not for `growpart`).

I ran that test and `growpart` completes without error
```
...
machine# NOCHANGE: partition 1 is size 20969439. it cannot be grown
...
```
At that point, it has used both, `sed` and `awk` AFAICT.
