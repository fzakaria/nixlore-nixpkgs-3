From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost fiber: compile error stray '\357' in program
Date: Sun, 30 Sep 2018 21:14:57 +0000
Message-ID: <47537.c425752654@nixpkgs.nixlore.dev>
In-Reply-To: <47537@nixpkgs.nixlore.dev>
References: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-425752654
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spotting this bug!
Results of a brief analysis:
- I verified that `nix-build boost.src` produces a source tarball whose sha256 matches upstream data: https://www.boost.org/users/history/version_1_67_0.html, so we're downloading the correct source.
- The file `context_spmc_queue.hpp` is ok in the source tarball
- Build output (produced locally on x86_64-linux with `nix-build boost --check`) contains a broken version of `context_spmc_queue.hpp` with the `<feff>` character.

This means that the file gets messed up somehow during the build process. This might be a symptom of  a more general issue.

cc maintainers @peti @wkennington
cc @dtzWill
