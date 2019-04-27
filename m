From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Sat, 27 Apr 2019 13:39:09 +0000
Message-ID: <60260.c487286907@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-487286907
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem with the current wrappers is that since it uses bash it cannot work with setuid. This would be solved by the use of a C-based wrapper.

I've made some progress making a C++ wrapper, but it cannot be a drop-in replacement because it's not bash. For example:
- `--argv0 '$0'` which is used in several places relies on variable expansion. This special case could be handled transparently but it's probably better to have something like `--argv0-wrapper` (i.e. argv0 is the path to the wrapper script, which is what this does - note that the original argv0 is inaccessible anyway).
- `--run <bash code>` cannot be implemented. Some examples: `--run "export ANGBAND_PATH=\$HOME/.sil"`, `--run "cd $packagePath"`, `--run "[ -n \"\$DISPLAY\" ] && ...`. Even if it supported running programs, they couldn't make any environment changes or add to `extraFlagsArray`. Expansions of variables like `$HOME` could be implemented,  and `cd` can be supported as specific command (`makeWrapper ... --cd <directory> ...`).

In general it seems like like can be done, but some cases would need to be handled differently, possibly by patching the application code or by sticking with the bash wrapper.
