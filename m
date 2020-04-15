From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapPythonPrograms should not add (propagated) build inputs to wrappers
Date: Wed, 15 Apr 2020 14:43:52 +0000
Message-ID: <24128.c614082277@nixpkgs.nixlore.dev>
In-Reply-To: <24128@nixpkgs.nixlore.dev>
References: <24128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24128#issuecomment-614082277
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this change is made, the Python section should have documentation that explains how you are meant to add dependencies that expose CLI executables on PATH to build environment (usable in nix-shell) or runtime environment (your own Python scripts calling other executables) or both.

Clearly. This whole "add your (non-)Python deps to `propagatedBuildInputs` and their `bin/`s get added to the wrapper" was a convenient thing added years ago, but its not correct, at all.

> And I see no .dev references there.

Right. That's because it has been fixed since then for *this case*.
