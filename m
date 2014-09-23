From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose function 'step' in build process for debugging
Date: Tue, 23 Sep 2014 15:45:55 +0000
Message-ID: <4234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4234
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interactive derivation building process, we ought to provide a shell function called "step" or "build-step", which runs the next build phase and (on success only) iterates the internal step counter.

The important thing is that one should be able to _perfectly_ emulate an automated build, by running 'step' until the entire build is complete (at which point the function should only emit a "You're done" message of some sort). If this does not reliably behave like an automated build does, it's nearly useless for debugging builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4234
