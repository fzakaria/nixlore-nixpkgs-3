From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Sat, 11 Jan 2020 00:39:31 +0000
Message-ID: <77452.c573258679@nixpkgs.nixlore.dev>
In-Reply-To: <77452@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#issuecomment-573258679
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, mentioning me and @joachifm before merging would have been nice. Also, for vulnerable software there's a `knownVulnerabilities` mechanism, so I'd say :-1: to removing this completely anyway.

So, tl;dr: I'd say let's revert and mark those as vulnerable instead for now, while we work out the solution to the problems discussed below.

The main problem there is that tor-browser 9.0 became kinda broken after they integrated tor-button and tor-launcher into the browser itself. Firstly, tor-launcher is not a `.gitsubmodule`, thus the fetching of sources is kinda broken if you want to build it with the launcher. Secondly, the usual unbundling patches from SLNOS do work and the newer versions of it do build, but building with `--disable-tor-launcher` produces a broken tor-browser (about:settings crashes). Which, with the problems outlined below, resulted in the SLNOS maintainer of tor-browser patches throw a bit of a fit and resign. Which gives us the current state.

I've been fiddling with the code there to make `--disable-tor-launcher` work with some ugly patching around, and I even have a version that seems to work now (needs a couple more days of testing, though), but there are several problems.

In the first place, the idea of `firefoxPackages.tor-browser` was to make an app conforming to the UNIX-way, and the upstream tor-browser is now an non-UNIX agglomeration of many things (e.g., it wants to start tor daemon by itself now, thus throwing away the usual separate-user isolation and etc, which, btw, uncomfortably reminds me of libpulse of PulseAudio, ugh). Thus, even if we are okay with carrying a rather ugly patch to make `firefoxPackages.tor-browser` with `--disable-tor-launcher` actually work (which, I'd say, is probably okay), and, possibly, another patch to tame the integrated tor-button so that it would not throw a fit when working without direct access to tor daemon (which does not seem to be a problem now, but that needs testing), we would probably still need a separate version for our `tor-browser-bundle`, which would now need to be reworked to integrate with integrated tor-launcher (which I did not manage to successfully build yet).

So, in short, I can make fresh versions of `firefoxPackages.tor-browser` work in short order. But I can't make `tor-browser-bundle` work in short order, and I don't really want to spend time trying as `firefoxPackages.tor-browser` works for me.

/cc @joachifm on the latter point, I guess
