From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 17:55:16 +0000
Message-ID: <35543.c368589747@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368589747
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this makes a lot more sense now. I've also been reading from the 17.09 manual, not the unstable manual, which made things even more confusing :grinning: 

So yes, things are all working as expected and this is fine. A few things that I think might be better than the status quo:

1. We need better names for these stages, despite their ubiquity. Especially `targetPackages` not actually being "packages which target your target" is very confusing.
2. `depsBuildBuild` is a really confusing name.
3. If we're going to stick with the splicing approach (and I'm not convinced we shouldn't just require specifying the source package set more explicitly somehow), `nativeBuildInputs` should mean "target-unaware" stuff and something new, like `crossBuildInputs`, should be used if you need to explicitly include a cross-compiler whose host is the build-system.

Proposal: `buildSystemInfo`, `systemInfo`, and `crossSystemInfo` corresponding to `buildPackages`, `pkgs`, and `crossPackages` which are selected from `nativeBuildInputs`, `buildInputs`, and `crossBuildInputs`. Ideally I'd like to make the latter set `buildInputs`, `inputs`, and `crossBuildInputs`.
