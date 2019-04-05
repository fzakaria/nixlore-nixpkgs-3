From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nauty: disable cpu feature detection
Date: Fri, 05 Apr 2019 20:10:07 +0000
Message-ID: <58961.c480406731@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961#issuecomment-480406731
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra (this probably needs to be split off in a tracking issue) there's also the issue of the build farm having machines not having that instruction, while the others too. If the minimum supported features are defined, the build farm will need to be adjusted accordingly.

The solution might be to default to performant builds, and the package requiring a `requiredSystemFeature` of something like `cpu-popcnt`, every machines tagged accordingly. An end-user requiring this to be run on platforms missing the feature could override the package as needed.

And a question: would it be helpful if all cpu features were made available as a system feature within nix, maybe automatically `"cpu:${feature}"`, meaning that it's not a configurable variable, but a runtime variable; no need to add new features to blacklist for reproducibility / perfs purposes, only require the right one. (Though it'd need policing in Nixpkgs to not abusively tag all features as required when not needed).

I'm thinking we already have similar issues in aarch64-land, where I've had binaries failing to run on Cortex-A53, being built on a Cortex-A96; though rebuilding locally it worked. (Don't remember what exactly.) As far as reproducibility goes, I don't know how ready we are with facing CPU features detection. I can't find anything quickly about that on the reproducible builds' website.

So uh, recap of the issues:

 * Some software detects CPU features.
 * Our build farm is heterogenous CPU-wise.

And things that aren't issues:

 * Things are being run on mis-matched CPUs with differing feature sets.
