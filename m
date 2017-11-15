From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: consistent type for genericBuild phases
Date: Wed, 15 Nov 2017 02:55:17 +0000
Message-ID: <31682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31682
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A issue that hit me quite a few times is that most docs refer to the build phases in a nix-shell via
patchPhase/configurePhase etc. Sometimes I got surprised that configurePhase would do nothing. Only recently did I realize (as a sideeffect of someone telling me about `set|less`) that sometimes  `$configurePhase` was fine while sometimes it should be `$eval "$configurePhase"`.
Isn't there a way to always be able to use the function `configurePhase` ? This would reduce the cognitive load and prevent rookie misunderstandings.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31682
