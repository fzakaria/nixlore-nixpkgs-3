From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux module: Fix escaping in TMUX_TMPDIR
Date: Thu, 30 May 2019 14:36:00 +0000
Message-ID: <62136.c497352355@nixpkgs.nixlore.dev>
In-Reply-To: <62136@nixpkgs.nixlore.dev>
References: <62136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62136#issuecomment-497352355
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#reviewing-contributions-module-updates

##### Reviewed points

- [x] changes are backward compatible
- [x] removed options are declared with `mkRemovedOptionModule` (*none*)
- [x] changes that are not backward compatible are documented in release notes (*none*)
- [x] module tests succeed on ARCHITECTURE (*no tests available*)
- [x] options types are appropriate (*not changed*)
- [x] options description is set (*not changed*)
- [x] options example is provided (*not changed*)
- [x] documentation affected by the changes is updated (*none*)

##### Possible (but certainly not necessary) improvements

* The commit message could be changed to match the format given in https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches , e.g. "nixos/tmux: Fix escaping in TMUX_TMPDIR".
* I cannot reproduce the error message in the commit message's body. When the issue occurs (with this pull request applied), I'm seeing this instead: `error creating /run/user/$(id -u)/tmux-1234 (No such file or directory)`. Maybe the commit message was accidentally passed through a shell?

##### Comments

* I had a hard time to exact the bug fixed by this pull request as -- under normal circumstances -- `pam_systemd` correctly sets `XDG_RUNTIME_DIR` and the default value for `TMUX_TMPDIR` is not needed. In case someone else wants to investigate why the default value (thus the pull request at hand) is helpful: I added a systemd user service that sleeps 30 seconds while starting and thereby provokes a timeout in `pam_systemd` during login which prevents `XDG_RUNTIME_DIR` from being set. This renders `tmux` unable to start without this pull request.
* With this pull request applied, `tmux` works even without `XDG_RUNTIME_DIR`.
* The `tmux.nix` module has no maintainer set.
* I recommend merging this (trivial) pull requests.
