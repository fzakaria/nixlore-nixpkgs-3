From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPythonPackage uses postFixup for itself
Date: Tue, 11 Aug 2015 17:19:07 +0000
Message-ID: <9204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9204
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression that pre/post hooks were available to users. But in the case of python packages, or rather the standard buildPythonPackage function, uses postFixup for itself. This makes it a bit cumbersome if you want to do something custom _after_ the wrapping has taken place (without manually copying the postFixup hook from buildPythonPackage...).

I don't know whether this is best fixed by adding another kind of phase, or if the wrapping currently done in postFixup should be moved to the end of installPhase (before calling postInstall).

The use case I had in mind was to generate bash-completion files for python programs that use "click" or "argh". But to do that we need to be able to run the _wrapped_ python program at the end of the build/install phase.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9204
