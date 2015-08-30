From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: accept `--argv0` flag
Date: Sun, 30 Aug 2015 22:02:21 +0000
Message-ID: <9562.c136204002@nixpkgs.nixlore.dev>
In-Reply-To: <9562@nixpkgs.nixlore.dev>
References: <9562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9562#issuecomment-136204002
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, by "unchanged" (during wrapping) I meant what firefox needs – i.e. if you wrap a symlink, you will still get the original $0 and not some .foo-wrapped.

I'm still not sure we're on the same page here. In a call `makeWrapper $old $new`, is `$old` what you mean when you say "original $0"? To me, the "original $0" is the `$0` that was assigned by the shell at runtime, which is usually the same as `$old`, unless you intentionally invoked with `exec -a` (in which case I think the wrapper should not override your intentional choice). The timeline of this feature is this:
1. Prior to c234f37b5995457e2a5b518648e6735612cb3c27, calling `makeWrapper $old $new` sets `$0=$old`, so that calls to `wrapProgram foo` sets `$0=/nix/store/.../.foo-wrapped`. We all agree this behavior is bad.
2. After that revision, wrapped executables are always invoked with the same `argv[0]` that the wrapper was invoked with. Note that `$0` is still `$old` unless you intentionally used `exec -a` (which the wrapper should respect!), so nothing breaks _unless_ the package relied on the old (broken) `argv[0]=/nix/store/.../.foo-wrapped` behavior.
3. Firefox really does rely on the broken behavior. (Actually, it just needs the prefix of the path, it doesn't seem to care about `basename $0`.)

So, I'm not sure what your position is on this feature.
