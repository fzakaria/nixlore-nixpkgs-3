From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Fri, 24 Aug 2018 11:03:42 +0000
Message-ID: <45512.c415726939@nixpkgs.nixlore.dev>
In-Reply-To: <45512@nixpkgs.nixlore.dev>
References: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512#issuecomment-415726939
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch seems to apply cleanly, the hardcoded line numbers are not an issue, but it seems the version of clang we're using is not new enough, as it's missing this: http://llvm.org/viewvc/llvm-project?view=revision&revision=241542:
```
tools/osx/xcode_locator.m:67:3: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
  NSMutableDictionary<NSString *, XcodeVersionEntry *> *dict) {
  ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:117:8: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
static NSMutableDictionary<NSString *, XcodeVersionEntry *> *FindXcodes()
       ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:121:3: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
  NSMutableDictionary<NSString *, XcodeVersionEntry *> *dict =
  ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:179:3: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
  NSMutableDictionary<NSString *, XcodeVersionEntry *> *dict) {
  ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:180:3: error: type arguments cannot be applied to non-parameterized class 'NSSet'
  NSSet<XcodeVersionEntry *> *distinctValues =
  ^    ~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:182:35: error: type arguments cannot be applied to non-parameterized class 'NSMutableSet'
  NSMutableDictionary<NSString *, NSMutableSet <NSString *> *> *aliasDict =
                                  ^            ~~~~~~~~~~~~~
tools/osx/xcode_locator.m:182:3: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
  NSMutableDictionary<NSString *, NSMutableSet <NSString *> *> *aliasDict =
  ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:206:3: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
  NSMutableDictionary<NSString *, XcodeVersionEntry *> *dict) {
  ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tools/osx/xcode_locator.m:263:5: error: type arguments cannot be applied to non-parameterized class 'NSMutableDictionary'
    NSMutableDictionary<NSString *, XcodeVersionEntry *> *dict = FindXcodes();
    ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
Seems odd though given that that rev is from three years ago, might be some configuration issue with how we build clang?

> Uh, what? Can we please not hardcode line numbers?

Doesn't `diff` output also hardcode numbers? I suppose if it's more lenient we could generate a patch and apply it, but it would still depend either on the exact number, or the exact text surrounding the place where we want to add text.
