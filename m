From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider having glibc print warnings when LD_LIBRARY_PATH contains empty segments
Date: Wed, 01 Jan 2020 21:06:06 +0000
Message-ID: <76802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76802
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a bad security bug in #67234 caused by the chromium derivation modifying `LD_LIBRARY_PATH` and unintentionally adding an empty segment (typically caused by a leading or trailing `:`). Empty segments cause glibc [to look for shared libraries in the current working directory](https://lwn.net/Articles/99372/). This is particularly dangerous with programs that may frequently be started from a directory with untrusted files.

Because the empty-segment->"load .so from cwd" behavior is very dangerous and almost always unintended, I propose patching our glibc to emit a scary warning when an empty segment is present in `LD_LIBRARY_PATH`. This would help shake out [additional security bugs](https://joshumax.github.io/general/2017/06/08/how-torch-broke-ls.html) in both nixpkgs and the software within it. The loading behavior would not be changed, it would just emit a warning to stderr so that we know what to fix, and to detect new regressions early.

To mitigate problems with the rare software that relies on this behavior and where warnings in stderr are unacceptable, a new environmental variable could be used to control the warning.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76802
