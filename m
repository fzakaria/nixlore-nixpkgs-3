From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: StrategoXT installation fails on Mac OS X 10.10.x
Date: Thu, 26 Mar 2015 23:15:31 +0000
Message-ID: <7018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the master as of today:

```
Undefined symbols for architecture x86_64:
  "_ERR_isErrorError", referenced from:
      _ERR_fdisplayError in libErrorAPI_la-display.o
      _ERR_liftError in libErrorAPI_la-lift.o
  "_ERR_isErrorFatal", referenced from:
      _ERR_fdisplayError in libErrorAPI_la-display.o
      _ERR_liftError in libErrorAPI_la-lift.o
  "_ERR_isErrorInfo", referenced from:
      _ERR_fdisplayError in libErrorAPI_la-display.o
      _ERR_liftError in libErrorAPI_la-lift.o
  "_ERR_isErrorListEmpty", referenced from:
      _ERR_fdisplaySummary in libErrorAPI_la-display.o
      _ERR_liftSummary in libErrorAPI_la-lift.o
  "_ERR_isErrorWarning", referenced from:
      _ERR_fdisplayError in libErrorAPI_la-display.o
      _ERR_liftError in libErrorAPI_la-lift.o
  "_ERR_isLocationAreaInFile", referenced from:
      _ERR_liftLocation in libErrorAPI_la-lift.o
  "_ERR_isSubjectListEmpty", referenced from:
      _ERR_fdisplaySubjects in libErrorAPI_la-display.o
      _ERR_liftSubjects in libErrorAPI_la-lift.o
  "_ERR_isSubjectLocalized", referenced from:
      _ERR_fdisplaySubject in libErrorAPI_la-display.o
      _ERR_liftSubject in libErrorAPI_la-lift.o
  "_PERR_isErrorError", referenced from:
      _PERR_lowerError in libErrorAPI_la-lower.o
  "_PERR_isErrorFatal", referenced from:
      _PERR_lowerError in libErrorAPI_la-lower.o
  "_PERR_isErrorInfo", referenced from:
      _PERR_lowerError in libErrorAPI_la-lower.o
  "_PERR_isErrorListEmpty", referenced from:
      _PERR_lowerErrors in libErrorAPI_la-lower.o
  "_PERR_isErrorWarning", referenced from:
      _PERR_lowerError in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharBackslash", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharCharsEmpty", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharDecimal", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharNewline", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharNormal", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharQuote", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLexStrCharTab", referenced from:
      _PERR_lowerStrCon in libErrorAPI_la-lower.o
  "_PERR_isLocationAreaInFile", referenced from:
      _PERR_lowerLocation in libErrorAPI_la-lower.o
  "_PERR_isSubjectListEmpty", referenced from:
      _PERR_lowerSubjects in libErrorAPI_la-lower.o
  "_PERR_isSubjectLocalized", referenced from:
      _PERR_lowerSubject in libErrorAPI_la-lower.o
ld: symbol(s) not found for architecture x86_64
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:373: recipe for target 'libErrorAPI.la' failed
```

By all accounts, it looks like StrategoXT has been failing for quite some time. This is frustrating for those of us trying to learn Nix by following the Nix Pills, which use aterm from StrategoXT early on to inspect the content of derivations—a very useful thing to be able to do, and not just for pedagogical reasons!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7018
