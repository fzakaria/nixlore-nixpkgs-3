From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnumake42 (Darwin)
Date: Sat, 02 Jan 2027 01:52:43 +0000
Message-ID: <610394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610394
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Build `gnumake42` on Darwin at Nixpkgs commit b394e4a1c9ad2bed9f6ecc58658263c4552d28ae.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358211225

### Relevant log output

```console
glob.c:212:10: warning: '__alloca' macro redefined [-Wmacro-redefined]
  212 | # define __alloca       alloca
      |          ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/alloca.h:40:9: note: previous definition is here
   40 | #define __alloca(size)  __builtin_alloca(size)
      |         ^
glob.c:195:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  195 | my_realloc (p, n)
      | ^
glob.c:296:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  296 | next_brace_sub (begin)
      | ^
glob.c:343:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  343 | glob (pattern, flags, errfunc, pglob)
      | ^
glob.c:799:27: error: incompatible pointer types passing 'char **' to parameter of type 'char *'; dereference with * [-Wincompatible-pointer-types]
  799 |             = (char **) realloc (pglob->gl_pathv,
      |                                  ^~~~~~~~~~~~~~~
      |                                  *
glob.c:918:24: error: incompatible pointer types passing 'char **' to parameter of type 'char *'; dereference with * [-Wincompatible-pointer-types]
  918 |                 = (char **) realloc (pglob->gl_pathv,
      |                                      ^~~~~~~~~~~~~~~
      |                                      *
glob.c:973:39: error: incompatible pointer types passing 'char **' to parameter of type 'char *'; dereference with * [-Wincompatible-pointer-types]
  973 |               new_pathv = (char **) realloc (pglob->gl_pathv,
      |                                              ^~~~~~~~~~~~~~~
      |                                              *
glob.c:1051:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1051 | globfree (pglob)
      | ^
glob.c:1067:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1067 | collated_compare (a, b)
      | ^
glob.c:1089:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1089 | prefix_array (dirname, array, n)
      | ^
glob.c:1157:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1157 | __glob_pattern_p (pattern, quote)
      | ^
glob.c:1199:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
 1199 | glob_in_dir (pattern, directory, flags, errfunc, pglob)
      | ^
glob.c:1364:23: error: incompatible pointer types passing 'char **' to parameter of type 'char *'; dereference with * [-Wincompatible-pointer-types]
 1364 |         = (char **) realloc (pglob->gl_pathv,
      |                              ^~~~~~~~~~~~~~~
      |
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/z0mk6sigm5fldx7c1ssgvsndnpdnv1r2-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610394
