From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: notmuch: revert 6258728, move sourceRoot setting to top-level
Date: Tue, 31 Mar 2015 08:21:31 +0000
Message-ID: <7102.c87992413@nixpkgs.nixlore.dev>
In-Reply-To: <7102@nixpkgs.nixlore.dev>
References: <7102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7102#issuecomment-87992413
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it was like this before 6258728318fe55faef64285e614fe97edc7b9111. The problem is that this `sourceRoot` breaks when you override `src` in top-level `notmuch`.

The best solution would be to set this `sourceRoot = "bindings/python"` and have a `fetchurl` that does the `unpackPhase` (and `patchPhase` too, preferably).
