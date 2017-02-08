From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: determinism of the interpreters and bytecode (pyc) files
Date: Wed, 08 Feb 2017 21:55:52 +0000
Message-ID: <22570.c278474343@nixpkgs.nixlore.dev>
In-Reply-To: <22570@nixpkgs.nixlore.dev>
References: <22570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22570#issuecomment-278474343
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a performance issue; as I described in #22569 (coincidentally filed minutes before this), the wrong timestamps causes python to ignore the cached bytecode and re-compile every library on every invocation.

Notably irritating to me, this causes nvr (neovim-remote) to take 0.3 seconds instead of 0.1 seconds to run.

It seems to my relatively nix-inexperienced intuition that byte-wise patching all .pyc files generated in a python interpreter or library build to have timestamp 0 in postBuild or preInstall or some such should be a straightforward fix; am I missing something?
