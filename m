From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 13:46:58 +0000
Message-ID: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something I personally ran into when I tried to override a phase on an stdenv.mkDerivation derivative that set a custom builder; it would be nice (for newbies like me at least) if nixpkgs gave a warning when someone tries to use a phase that the builder doesn't provide.

With my current understanding of the current model, there doesn't seem to be a reliable way to provide something like this. I was told `The current design is that "if its an attribute for stdenv, it gets passed as an environment variable to the builder", so there is no signature`.

However maybe there is a mostly reasonable hack that could work?
For example, if any of the usual phases are set, mkDerivation checks if their names exist as substrings of the builder, and if they do not, there is a warning. This could be problematic if the builder calls out to other files for various hooks, but the main builder could contain a comment or somesuch, which would satisfy the "substring exists" criterium?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56785
