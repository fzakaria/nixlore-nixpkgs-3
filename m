From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extender?= =?utf-8?q?s_to_refer_to_refixer_=E2=80=A6?=
Date: Tue, 11 Jul 2017 21:53:19 +0000
Message-ID: <20927.c314583234@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-314583234
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 With this PR, if one were to use
```
makeExtensible (self: <... some expr involving self.extend ...>)
```
that would be no different than the current approach of
```
let topSelf = makeExtensible (self: <... some expr involving topSelf.extend ...>; in <...>
```
right?

Actually, now that I've thought about it some more, I suppose the difference is that `topSelf` in the above example captures the fixpoint of a given set of extensions, so `topSelf.extend` is _not_ identical to `(topSelf.extend (self: super: <...>)).extend`, and therefore composition breaks down in comparison to feeding `extend` into the attrs _before_ fixing (as this PR does).

If we were worried about shadowing `extend` as a potential package name we could, alternatively, expose `__fix__` before fixing, so for the (probably rare/esoteric) cases where one might otherwise want to use `self.extend`, they could instead use `self.__fix__` directly (less convenient, but doesn't use up another attr name). The idea being that we'd change `fix'` to:
```
# current def:
# fix' = f: let x = f x // { __unfix__ = f; }; in x;

# new def:
fix' = f: let x = f (x // { __unfix__ = f; }) // { __unfix__ = f; }; in x;
```
**EDIT**: No need to change `fix'` -- that's already how it behaves. Need more caffeine.

Another thought: worrying about shadowing `extend` is a little silly: we're already doing that from the point of view of the person using the package set (e.g. if the package set defines an `extend` package, no one from outside can make use of it anyway -- though other packages _inside_ can still refer to it). That's pretty inconsistent, and this PR addresses just that.

**TL;DR: I'm thinking we should merge this PR.** Thoughts, @Ericson2314?

Sorry for the winding, stream of consciousness style prose. I figure if anyone is as sleepy as I am, they too might miss some of the finer details, so I figured I'd leave this comment as is.
