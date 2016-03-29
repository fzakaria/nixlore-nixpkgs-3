From: "HittingSmoke" <HittingSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Directories created from fetchFromGitHub are not writable
Date: Tue, 29 Mar 2016 02:50:50 +0000
Message-ID: <14277.c202679466@nixpkgs.nixlore.dev>
In-Reply-To: <14277@nixpkgs.nixlore.dev>
References: <14277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14277#issuecomment-202679466
X-GitHub-Login: HittingSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm But why are they considered immutable at that point in the build process? The sources are not, and in this context the modules are just _more sources_ that haven't been used yet. Like I said before, `dontMakeSourcesWritable` is set to 0 by default for a reason. If a package fetched from GitHub is for a module it's just another part of the package source that hasn't been compiled yet.

If there's a _technical limitation_ that requires this, that's one thing.  But saying that the Nix store must never change and this violates that doesn't make sense to me when we're talking about pre-build source code. I'm sure it must not change after the package build, but saying it "must never change" even before the configure phase sounds very wrong to me.
