From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 23:38:47 +0000
Message-ID: <21268.c272661802@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-272661802
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/jobset/nixpkgs/sonarpulse-cross-tepid woo! We've reached parity!

@shlevy:

1. I think I want to merge `cross-tepid` first. It gets the fundamentals if the infra down, including `{host,build,target}Platform` without breaking ideally any hashes. That means I think most of the doc can be put with this too. Also, I can add a final commit to not splice when unneeded for performance. 

2. Some of the fixes in `cross-tepid` are rather sketchy. Maybe we fix them before merging `cross-tepid`? Or else right after. Also, I'm not sure if the cross boot stdenvs contains the right `gcc` or `libmpc`---`libmpc` might need another sketchy flag fix. 

3. Finally, the rest of the commits are basically a) using three phases ("build packages" vs "vanilla packages" in stdenv cross), and b) build wrappers stuff. That is where most the breakage, but also ultimate niceness, comes in. The breakage will make that take longer, so that's why I want to delay it.

What do you think?
