From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a new CPU type specifically for platform-independent Nixpkgs evaluation
Date: Tue, 19 Dec 2017 16:12:45 +0000
Message-ID: <32850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32850
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Evaluation should be possible on any platform. To enforce that, there should be a neutral platform specifically for evaluation checks.

There is already kernel `none`, just having that should be good enough practically (but not semantically). Ideally there should be a separate CPU type.

So, currently the best bet is:
```
nix-instantiate '<nixpkgs>' -A [attr] --eval --strict --argstr system mips64el-none
```
See discussion in https://github.com/NixOS/nixpkgs/commit/a9d212fea4d6631052d143d7151cacad909beabe and IRC logs from #nixos-dev for context:
```
<yegortimoshenko> gchristensen: it would be less work to add a new platform in
		 the future if at least one evaluation had `platform =
		 "unknown"` or something to the same effect  [13:47]
<gchristensen> yegortimoshenko: if you check out my "fix" commit, it already
	       makes adding new platforms fairly easy enough, because we can
	       fully evaluate the package on an arch even if it doesn't
	       support it  [13:48]
<vcunat> hmm, I'm not sure if we wouldn't get problems in stdenv already
								        [13:49]
<gchristensen> vcunat: previosu discussion:
	       https://github.com/NixOS/nixpkgs/commit/a9d212fea4d6631052d143d7151cacad909beabe
								        [13:50]
<yegortimoshenko> gchristensen: sure! what i mean is grahamcofborg doesn't
		 catch other derivations that depend on platform for
		 evaluation
<gchristensen> hmm I'm not sure I understand  [13:51]
<yegortimoshenko> i think there is probably a bunch of packages that don't
		 evaluate, say, on power8-linux  [13:52]
<vcunat> currently you don't have meta.platforms before evaluation of the
	 package
<vcunat> there's WIP but not finished yet
	 https://github.com/NixOS/nixpkgs/pull/22277  [13:53]
<yegortimoshenko> vcunat: i see, but still currently to make grahamcofborg
		 tests pass one can just make sure that their derivation
		 evaluates on all supportedPlatforms  [13:54]
<yegortimoshenko> that makes adding a new platform to supportedPlatforms
		 difficult
<vcunat> yes  [13:55]
<vcunat> we could evaluate on more of them
<yegortimoshenko> solution is to ensure that grahamcofborg evaluates
		 derivation at least once with invalid platform
<yegortimoshenko> like "unknown", or "undefined"
<vcunat> yes, that should be cheaper
<yegortimoshenko> or "grahamcofborg-linux"
<vcunat> except if stdenv doesn't evaluate, you won't even get meta  [13:56]
<vcunat> or anything inside mkDerivation
<vcunat> (thanks to laziness)
<vcunat> so we would probably have to introduce such dummy stdenv... but that
	 might actually have other uses - for platform-neutral stuff,
	 e.g. typically meta  [13:57]
<yegortimoshenko> vcunat: i think it's worthwile, i'll try  [14:03]
<yegortimoshenko> (to evaluate, and then i'll open an issue)
<vcunat> +1
```
/cc @grahamc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32850
