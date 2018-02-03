From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Remove $LD_LIBRARY_PATH handling
Date: Sat, 03 Feb 2018 23:10:36 +0000
Message-ID: <34259.c362863738@nixpkgs.nixlore.dev>
In-Reply-To: <34259@nixpkgs.nixlore.dev>
References: <34259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34259#issuecomment-362863738
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break building awesome on current master:

https://hydra.nixos.org/build/68619144/nixlog/1

```
 The Lua GObject introspection package is just a runtime dependency, so it is not
 necessary for building awesome. However, awesome needs it to run.
 Add AWESOME_IGNORE_LGI=1 to your environment to continue.
```

Perhaps that should be added?

(reverting this commit fixes the build for me, FWIW)
