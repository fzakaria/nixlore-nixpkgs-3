From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 02:12:01 +0000
Message-ID: <56227.c469506595@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469506595
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :+1: on idea. In my opinion several things have to be changed to make this uber awesome:

- module system has two types of checks: check or not to check, but here a new mode is introduced - check only what is known. It would be great to add this as first class support to module system
- nixdoc. But nixdoc is tricky - why would we document USE flags, but not document package-specific flags? Perhaps we can do partial documentation for latter - if package funcargs include an option, which is defined somewhere in USE set, then we list "this package is affected by these USE flags: [...]"
- it is very hard to find out all possible config options for all flags, but we know many are common between packages. (Is there any way? `grep` doesn't work here due to genericity of "config" word.) This would be a good place to figure out (and document) all config options, used in `nixpkgs`.
- we finally need an RFC for non-tested parts of Nixpkgs. 3 (or 4?) platforms are built, nixos tests are built, everything else is not built. static pkgs, musl pkgs, USE pkgs - are those all even documented, perhaps with EXPERIMENTAL yellow sign? Yes, I'd like to see more experimental stuff in nixpkgs, especially if it doesn't affect other parts. And documented that this is experimental.
- btw speaking of nixos tests: is it even possible to test `pulseaudio` USE flag in nixos test?
- I'm also :-1: on `extra` attribute. It isn't used in module system, hence it is of suspicious need. After you `evalModules`-ed, you can `builtins.intersectAttrs config.use configEval.use` to get original option definitions. Or am I missing something here? 
- and the minor: the scope override feature can be extracted as patch and merged fast, as it isn't controversial
