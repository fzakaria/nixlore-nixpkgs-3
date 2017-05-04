From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix CoreCLR
Date: Thu, 04 May 2017 12:52:30 +0000
Message-ID: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CoreCLR is currently marked as broken, because it's tricky to get building. @obadz helpfully posted a comment with issues encountered, which I'm just going to reproduce here. cc @ForNeVeR who's expressed interest in resurrecting CoreCLR too.

From @obadz:
> My recollection is quite hazy on the details but basically it was never clear (or documented in a way that I could find) where I was expected to fetch a bootstrapping compiler, where I was expected to put it, what commands I was expected to invoke to run the build, and even: after the the build, what was the relevant output files to keep and how should they be organized in a certain directory structure to be usable.
> 
> coreclr is only one of the subprojects that one needs to build to get to a useful setup. There's also corefx and a few others. Was also not clear to me what the exhaustive list was.
> 
> Here are some relevant issues/pulls:
> 
> dotnet/corefx#6770 (comment)
> dotnet/coreclr#917
> dotnet/coreclr#1198
> dotnet/coreclr#7573
> dotnet/coreclr#7675

(see https://github.com/NixOS/nixpkgs/commit/1dd16a93741c425880ac81d1e611af7be050c96b#commitcomment-21961855 for full context)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25498
