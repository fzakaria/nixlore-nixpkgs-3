From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sat, 27 Apr 2024 08:12:01 +0000
Message-ID: <8567.c2080411299@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2080411299
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone tried doing a `git-fast-export` then `git-fast-import`?

That won't work all of the time, as the fast-export format does not preserve all metadata perfectly (e.g. signed commits), so such a process won't necessarily create a repository containing a desired revision. It also gives little control over e.g. which tags are copied - we generally wouldn't want to copy all tags on reachable commits, because a developer may retroactively tag an old commit, breaking determinism.

As I understand, the constraints are:

- We need to create a Git repository containing *only* the specified revision (and optionally the revisions in its closure), and no other objects or refs.
- It can't just be a collection of loose object files, as that takes too much space on disk. We have to use Git pack files.
- We shouldn't use Git itself to create the new repository, as we don't control its determinism, and its implementation is subject to change.

Here is a start in that direction:  https://github.com/CyberShadow/misc/blob/master/git-copy-revs.d

This satisfies the first and second constraint, but not the third.

However, I think it wouldn't be too hard to replace the `git`-based object writer in that program with a stand-alone [pack file](https://git-scm.com/docs/pack-format) writer. The pack file format isn't too complicated. The implementation doesn't need to be perfect; just produce reasonably sized pack files that are readable by Git, and be deterministic.

Would such a program be usable in nixpkgs?
