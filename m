From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:56:42 +0000
Message-ID: <513364.rc3408724078@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408664805@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408664805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408724078
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613225642.wMGAKG3HuNO22YqkhYMQuZ9IHsYAdcrMBw-3EucRUJY@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    Whether to compile the user-space implementation for use on Linux with PREEMPT_RT. See
> +    https://linuxcnc.org/docs/html/code/building-linuxcnc.html#_building_for_run_in_place for more
> +    details.
> +  */
> +  enableUspace ? true,
> +
> +  /*
> +    LinuxCNC uses a couple of executable files with the setuid bit set to elevate privileges. It

Yes and no. The code is really finicky, as it tries to wrap three vastly different real-time APIs, while being organically grown over two decades, and highly tailored to the Debian way of doing tings. I'd much prefer not touching it. 

Though, upstream has improved things in that regard, and I see a good chance that later versions will do better. The second big issue is using `setuid` at all, IMHO three to four caps would suffice. Relevant discussion:

- https://github.com/LinuxCNC/linuxcnc/issues/3928 on detection of real-time mode
- https://github.com/LinuxCNC/linuxcnc/issues/3878 on supported real-time backends and their future (roadblock for further code cleanup)
- https://github.com/LinuxCNC/linuxcnc/pull/3964 PR adding support for no-setuid, capabilities based setup (basically this goes a long way of enabling us to drop this, but it is not on a released version yet)

In a couple of minor releases, we might be able to drop this altogether. I don't like the status quo, but after a lot of tinkering, this was the best compromise I could find.
