From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Sat, 28 Mar 2015 14:29:02 +0000
Message-ID: <6952.c87235882@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-87235882
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I didn't mean for you to split the PR, just the commits (now where are
> the toolchains?). But ok.
> 
> Oops. My misunderstanding.
> 
> Hm, I didn't think of that problem, that toolchain building will try to
> use programs from /bin. Even if we make crosstool-ng work properly
> stand-alone, possibly by using proot, what will happen with the generated
> toolchains? I fear that they will refer to /nix/store/\* paths that might be
> garbage collected at any time, because now Nix doesn't know about them.
> 
> I think, either we make it work pretty well out-of-the box, or not expose
> it as a package at all. IOW, just have the ct-ng.mkToolchain function. Ugh,
> but then again, how to create the configs? You'd need to poke around in
> menuconfig for that...
> 
> About the extra deps, are there any more in addition to perl? What about
> just depending on perl?
> 
> I haven't seen any other dependencies. So just depending on them might not
> be too bad.
