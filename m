From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Sat, 04 May 2019 15:19:24 +0000
Message-ID: <18995.c489335986@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-489335986
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We continue to be plagued by this; I've opened a new issue on #60919.

Copying the descrpition here, so that people subscribed here can see what it's about and subscribe there if interested (I think the discussion should probably continue there):

---

This is in some way a continuation of #18995 [GCC has unwanted flags](https://github.com/NixOS/nixpkgs/issues/18995).

Even though that one is marked as solved, I have over the last 2 years encountered many situations where silently `-O2 -D_FORTIFY_SOURCE=2` is added to builds where I have explicitly requested that a debug build be done (which should result in `-O0` / no `-O` flag being passed).

For example, right now on meson-based builds (on Darwin, but I believe on Linux too), if I set

```nix
mesonBuildType = "debug";
```

it does not have the desired effect unless I also add

```
hardeningDisable = [ "fortify" ];
```

because the fortify hardening adds `-O2 -D_FORTIFY_SOURCE=2` no matter what.

The same happend to me in various C++ builds, and it's always a big drag in development time when you just can't get your `-O0` debug builds working.

---

Reading the PR description of #28029, it says

> user supplied -O flags should take precedence over the hardening flags

so I suspect that this isn't good enough, because most development builds don't add `-O0` explicitly -- instead they add no `-O` flag at all, so even with the PR `-O2` is still added.

I think we must do _something_ about it because it's a total pain.
