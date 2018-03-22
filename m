From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Thu, 22 Mar 2018 17:33:33 +0000
Message-ID: <36669.c375393181@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-375393181
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the many comments, all.

So the intention of this was to restore the previous behaviour that has been in place for the past few NixOS releases using Nix <= 1.11. That is, the proposals of having per-drv /bin/sh or removing /bin/sh totally from the sandbox are out of scope here.

> Are there any known problems with our current /bin/sh? AFAIK all problems these days are from folks using machines/builders with a copy of Nix that didn't have the /bin/sh fixes.

Actually you are right, I checked again the two PRs that did some patchShebangs changes and they were for `$((` and `command`, so there were still some Hydra builders using the old versions, sigh... At least the Linux build slaves seem to be now fixed.

Still, I conceptually dislike using the busybox shell here. For one it's Linux-only. So if we ever grow a way to have a non-host /bin/sh in e.g. Darwin or even other Unices we'd be forced to have a different /bin/sh implementation there. And from a purity point of view I prefer a bug-for-bug / unspecified-behaviour compatible /bin/sh so the chance of old Nixpkgs versions from stopping working is as small as possible.

> If there is going to be a /bin/sh it needs to be as POSIX-compliant as we can make it-- for the sake of "purity"... even if that's an iterative process that breaks things along the way.

I personally don't see a reason why, given that Bash is open-source and ported to practically everywhere. And again in the current model of /bin/sh, it's also about potentially breaking existing .drvs.

I will look into the configure/compile flags more tomorrow, thanks for the tips.
