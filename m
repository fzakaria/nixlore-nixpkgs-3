From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 30 Aug 2018 16:56:50 +0000
Message-ID: <45727.c417391146@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417391146
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Yes, trying to build something is the exact thing I want to achieve. But before these meta.available checks, I could do that without editing a single line of code in Nixpkgs. After them, I no longer can. The task has been made harder due to those checks.

> You can only do that assuming rampant duplication where downstream packages constantly guess when their optional dependencies are available. Even with matthewbauer's plan, then allowedUnsupportedSystems will not save you if the thing in question is a dependency rather than the root derivation: you need to do the 1 step of editing the meta.platform so all the isSupportedOn stuff works. But unlike before, there's one edit per formally broken node, not that + one edit per dependency edge on such node.

I do not understand at all. If I find with `config.allowWhatever = true` that building package `foo` fails because a dependency `libbar` also doesn't compile on my platform, it tells me that the first thing I need to do is to fix `libbar` on my platform. And _only_ if that fails, I can consider investigating whether `libbar` is optional, or alternatively give up and conclude that `foo` doesn't work on my platform. Disabling something conditionally on a subset of platforms is something to be done as a last resort, given that it makes Nixpkgs work inconsistently on different platforms. (Of course there are some obvious exceptions like preferring to build  a Cocoa UI on Darwin instead of a X11 one)
