From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Sun, 29 Oct 2023 10:24:36 +0000
Message-ID: <63708.c1784058565@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-1784058565
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why dont we just outright build the Clear Linux kernel?

Xanmod kernel has patches from Clear Linux and it's available as a NixOS package.

**However, most of Clear Linux's performance isn't coming from the kernel but rather how the packages are compiled and various performance patches:**
https://github.com/clearlinux-pkgs/linux

---

Applying patches to kernel+package shouldn't be too hard.. **However, if you really want to have the same level of performance as Clear Linux you'd also have to use the same compiler optimizations** (custom flags) which isn't trivial in NixOS:

https://www.reddit.com/r/NixOS/comments/146wdfk/comment/jntesnq/
> Been there, done that. It's not worth it in my experience for a minimal Sway desktop due to compilation times and bugs: https://www.reddit.com/r/NixOS/comments/13auvya/comment/jjbndb8/
> 
> It's a shame considering x86_64-v3 + LTO is deployed in other distros such as OpenSuSE Tumbleweed and CachyOS

https://www.reddit.com/r/NixOS/comments/13auvya/comment/jjbndb8/
> Sure but not everything in NixOS is built from source. There's plenty of packages which unpacks pre-compiled .deb files, one example being google-chrome.
> 
> Also, it's worth to consider if the power consumption is actually worth it. Every time a package updates, everything which depends on it will be rebuilt due to the derivation getting a new hash which triggers its dependencies/build inputs to rebuild as well to ensure reproducibility.
> 
> Furthermore you can't actually use CCache system wide (yet and until foreseeable future). However, depending on how a derivation is packed, it might be possible to specify individual packages which should use the cache: https://github.com/NixOS/nixpkgs/issues/227940#issuecomment-1546660889
> 
> Also, just heads up. Chromium based packages don't play nicely with CCache if you end up specifying it manually. On my 5950X 16 core system, Chromiun build takes 1.5 - 2 hours and you have to restart the build from the beginning if it fails as there's no caching of build layers in NixOS.
> 
> I've been down this rabbithole before and it's just not worth it from my experience. Looking back, I'd rather go the Gentoo route if you want this level of customizability.
> 
> Anyhow, here's how to tweak build flags if you still want to try this endeavor: https://www.reddit.com/r/NixOS/comments/yww3mr/comment/iwlxvb5/

---

> Arch is doing that, and I raised an issue above this very comment.

CachyOS is doing it better 😉
