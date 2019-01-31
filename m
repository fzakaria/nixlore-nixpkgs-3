From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: support overriding experimental targets
Date: Thu, 31 Jan 2019 16:07:56 +0000
Message-ID: <54995.c459401555@nixpkgs.nixlore.dev>
In-Reply-To: <54995@nixpkgs.nixlore.dev>
References: <54995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54995#issuecomment-459401555
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question: is there currently a good way to interact with these arguments?

What I mean is-- often you'll want essentially a new llvmPackages set (at least llvm+clang, possibly libc++and other runtime libraries) built with a "llvm" that has a particular set of targets or such.

If there isn't, how are folks using this (or expected to use it)?  Would it be difficult to make this easier?

------

In the near-ish future we may end up building it as a giant repo since that's the direction the LLVM project has moved in the past few years and especially with the git monorepo migration.  And if we're building it all together *anyway* things might be somewhat easier re:plumbing a new set of targets.  Just mentioning so we don't create this nice abstraction that's immediately obsolete :).

Anyway, this change LGTM modulo a few details I'll look into shortly.  Mostly checking that llvmBackendList does what it sounds like it does ;).
