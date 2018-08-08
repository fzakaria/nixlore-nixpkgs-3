From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: treewide: Always prefix compilers
Date: Wed, 08 Aug 2018 17:19:08 +0000
Message-ID: <44583.c411484349@nixpkgs.nixlore.dev>
In-Reply-To: <44583@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583#issuecomment-411484349
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we have an unprefixed symlink for the host compiler? Even just something like:

```
ln -s $CC $out/bin/cc
ln -s $CXX $out/bin/c++
```

Would cover most use cases. Maybe one for gcc as well because that's often hardcoded.
