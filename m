From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 28 Nov 2014 20:00:51 +0000
Message-ID: <5162.c64925020@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64925020
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation! Sounds good to me.

Though it sounds like there is some confusion on what this patch did: This patch did not open up the directory for write for software installs. The mechanism used the standard etc creation facilities nixos provides that is used by other modules in a similar fashion.

Regardless, sounds like the issue is with supporting systemd-sleep hook "hacks" instead of using the prefered systemd mechanisms. Which is reasonable. No reason to add support for systemd facility that seems already deprecated! :-)

I get concerned when I read statements like "nixos users generally know this probably does not apply for them," That sounds like accepting a compromise on quality. Deferring till later is OK, but just accepting the situation is costly to support: Fix the docs once vs explain how they should be ignored many times.

I presume the goal is to resolve all these types of issues eventually. This change will only focus on resolving the systemd-sleep references. If I see others in systemd then I'll just file an issue for now. Unless you'd prefer for me to update all systemd manual pages that reference invalid directories as part of this change?

So, the proposed changes are:
1. Patch the manual pages to clearly state what NixOS supports. Document the NixOS config that should be used. A reference to how systemd-sleep works on other OSs will remain but only for comparison.
2. Change the interface and implementation as described above.

The implementation won't support systemd-sleep hooks _exactly_ as the manual page states. systemd-sleep hook scripts receive an argument post resume that indicates what type of sleep is being resumed from. The hooks, in this case, will receive "resume". I don't know of a hook that differentiates on the type of sleep being resumed from. All the hooks I use, including the upower one, just care about the type of sleep that is going to happen or post any sleep.

Sound good?
