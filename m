From: "gcp" <gcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression on 17.03: firefox 52 tabs keep on crashing
Date: Wed, 10 May 2017 19:30:43 +0000
Message-ID: <24295.c300588575@nixpkgs.nixlore.dev>
In-Reply-To: <24295@nixpkgs.nixlore.dev>
References: <24295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24295#issuecomment-300588575
X-GitHub-Login: gcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does NixOS make it's own builds of Firefox? The official Mozilla releases won't ship Linux content sandboxing until Firefox 54, and this crash is because of a sandbox violation. I can't see whether it's the content process, but the use case suggests so. (There's a more strict sandbox for DRM/EME plugins)

There's several issues at play here, one is that getrlimit is supposed to be whitelisted (https://dxr.mozilla.org/mozilla-central/source/security/sandbox/linux/SandboxFilter.cpp#749) so this is a bit strange, but there might be an interaction with ugetrlimit in play.

The other is that there's an option for distros to whitelist certain syscalls if the libc/libraries they ship require one that wasn't anticipated (as might be the case here), named "security.sandbox.content.syscall_whitelist", but this was only introduced in Firefox 54. In other words, you aren't supposed to be running a sandboxed version without the option to allow any holes the distro needs.
