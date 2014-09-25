From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimising store breaks ruby?
Date: Thu, 25 Sep 2014 01:26:03 +0000
Message-ID: <4266.c56762600@nixpkgs.nixlore.dev>
In-Reply-To: <4266@nixpkgs.nixlore.dev>
References: <4266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4266#issuecomment-56762600
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I may have figured this out, and of course it has nothing to do with the bash update.  It looks like the ruby expression gets its source from another directory in the nix store:

```
unpacking source archive /nix/store/d15d5pz55ps8mfsh0kq8avnzrwqf0677-ruby-v1_9_3_547-src
```

I told nix to hardlink identical files, so I guess that's how the two files got hardlinked.

I guess somehow my other copy of this source directory (the one depending on the older version of bash) somehow ended up with these files not hardlinked, so the build succeeds.

I will rename the issue be about hard links rather than the bash update...
