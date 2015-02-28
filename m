From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: refactor to generic
Date: Sat, 28 Feb 2015 10:27:27 +0000
Message-ID: <6602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6602
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to make this generic I had to add a way to handle differences between version.  FFmpeg has always used the same configure script since its first release (0.5), and typically options are only added, but in a few rare cases may be changed or removed.  Being as consistent as it has, I used the branch that the change was added in as a minimum version to know whether it should pass the configure flag or not (in most, but not all cases).  I am not particularly fond of doing it this way, but the alternative is having a separate builds for each version.  To date maintaining branches independent of one another hasn't worked out well in the sense that each branch is currently setup in very different manners, have different feature sets (not because they aren't available in the version) and it becomes much harder to maintain.  This generic method is a bit complicated, but it clearly lays out all options and the versions in which they apply.  I have already laid out the ground work for all past options, so maintenance should only involve future changes.

Optionals no longer use global settings (e.g. `config.ffmpeg.<optional>`) as this does not allow for having configuration settings specific to versions.

All features are enabled by default, with exception to large dependencies like samba, some legacy features, and anything that would conflict with the GPL/LGPL.

I have added a number of asserts to help ensure that enabling and disabling features does not produce unintended results.  FFmpeg's configure script is flawed in a few ways because you can explicitly enable the ffmpeg executable and also disable a feature required to build the executable, but the build will succeed without error even though the executable was never built.  I still need to add additional tests to prevent these scenarios further.

Platforms such as Cygwin and Darwin may pose problems for some version and might take a bit of work to make sure everything builds correctly, but should be doable.  I want to make sure that all features that can build for a given platform do work rather than just disabling them as a work around unless absolutely necessary (such as how libass is currently disabled for darwin).

Currently I added all possible branches, however I don't intend for them to be added. Let me know what versions should be kept.  Currently (after my changes) we build against 0.10, 1.2, 2.2, 2.5, and some broken packages that were using 0.6.90 I changed to use 0.5 in case they are ever fixed since 0.6.90 is not an official release.

There are maintainer notes in the comments in which I detailed anything that doesn't work on a given branch with a brief explanation in case anyone wants to add a fix in the future, or if fixes are ever back ported.

Any dependencies that have not been packaged or are packaged but cause build failures are detailed in the maintainer notes.  Most missing dependencies I have already started working on and I will add them as I get to them.

@Fuuzetsu @vcunat @edolstra @viric @bluescreen303 (anyone who has dealt with FFmpeg)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6602
base-commit: e3c2b4ecbfd97bee5b749fadea3bc3b25fbfcfdb
