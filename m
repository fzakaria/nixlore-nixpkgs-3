From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Mon, 09 Apr 2018 18:23:39 +0000
Message-ID: <38639.c379847243@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-379847243
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, we need a pentastate or maybe even hexastate?

known-working expression
most likely working (judging from success on other platforms)
unknown
most likely broken
known-broken but probably fixable (tachyon on macOS: we failed to build it, but there is upstream code to support that platform)
known-broken and probably currently unfixable (libseccomp on macOS)

Then, for cross-compilation, we need the build to work on build-system, and the resulting code to run on the host-system.

The pain comes when we get a cross-compiled package that works only when build-bitness and host-bitness are the same…
