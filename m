From: "AMDmi3" <AMDmi3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show that we have patches in version?
Date: Mon, 11 Nov 2019 16:41:56 +0000
Message-ID: <73228.c552519825@nixpkgs.nixlore.dev>
In-Reply-To: <73228@nixpkgs.nixlore.dev>
References: <73228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73228#issuecomment-552519825
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AMDmi3 do you have a suggestion how to represent distro-specific patches in a version number? Is there a common practice distros use?

First of all, there are 2 distinct issues here, and I'm not sure which one you're primarily talking about.

The first one is conveying package updates where upstream version doesn't change (and that include adding patches). This is done by almost all repositories in some form of package revision, e.g. basically an additional version component (visibly and unambiguously separated from upstream version though). For example, in FreeBSD it would be `1.2.3` → `1.2.3_1` → `1.2.3_2` etc. Repology effectively strips these. And for Debian it's in fact much more complex than just a simple number, and they may append huge and complex suffixes.

If nix wants to implement these, the best would be to implement it as a separate field (e.g. `{"version": "1.2.3", "revision": 2}`, so there's no need to split it from the version. If it has to be part of the version, any suffix would do as long as it can be stripped reliably, e.g. a separator should be used which may never be encountered in the upstream version part.

Another issue is packaging a software repackaged by another distro - Debian in this case, and in fact I haven't encountered any cases with other distros as only Debian always repackages the sources, and thus sometimes becomes the new upstream if the original upstream is gone or inactive for decades. In this case, whole Debian version has to be imported (as "upstream version"), including the Debian revision (or larger suffix), and Repology cannot strip this that easily. For now, this is solved by specific kind of rules not unexpectedly called "debianism". These currently work the same ways as "devel" rules, e.g. effectively allow a newer version (e.g. with Debian suffix) to exist without making an older one (original upstream which most distros prefer) outdated.

If nix wants to improve support for these, I'd suggest making it more apparent that the suffix comes from Debian (e.g. `0.3.24` → `0.3.debian.24`). This way both the users would know that the package comes from Debian instead of original upstream, and Repology would be able to handle these suffixes automatically. In future, it may be possible to do handle version comparison for there as a special case, e.g. it would be possible to compare versions known to come from debian with complete debian versions (as opposed to stripped ones as it's done now).
